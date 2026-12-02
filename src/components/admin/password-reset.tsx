"use client";

import { useState } from "react";
import { searchStudentsForResetAction, resetStudentPasswordAction } from "@/actions/admin.actions";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { Button } from "@/components/ui/button";
import { Search, KeyRound, Loader2, Copy, CheckCircle, AlertCircle, RefreshCw } from "lucide-react";

interface Student {
  student_code: string;
  name: string;
  user_id: string | null;
  email: string | null;
}

interface ResetResult {
  password: string;
  email: string | null;
  student_code: string | null;
}

export function PasswordReset() {
  const [query, setQuery] = useState("");
  const [results, setResults] = useState<Student[]>([]);
  const [searched, setSearched] = useState(false);
  const [selected, setSelected] = useState<Student | null>(null);
  const [useCustom, setUseCustom] = useState(false);
  const [customPassword, setCustomPassword] = useState("");
  const [searching, setSearching] = useState(false);
  const [resetting, setResetting] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [result, setResult] = useState<ResetResult | null>(null);
  const [copied, setCopied] = useState(false);

  async function handleSearch(e: React.FormEvent) {
    e.preventDefault();
    setError(null);
    setResult(null);
    setSelected(null);
    setSearching(true);
    try {
      const res = await searchStudentsForResetAction(query);
      if ("error" in res && res.error) {
        setError(res.error);
        setResults([]);
      } else {
        setResults(res.students || []);
      }
      setSearched(true);
    } finally {
      setSearching(false);
    }
  }

  async function handleReset() {
    if (!selected) return;
    setError(null);
    setResult(null);
    setResetting(true);
    try {
      const res = await resetStudentPasswordAction({
        userId: selected.user_id || undefined,
        studentCode: selected.student_code,
        password: useCustom ? customPassword : undefined,
      });
      if ("error" in res && res.error) {
        setError(res.error);
      } else if ("success" in res) {
        setResult({
          password: res.password as string,
          email: res.email as string | null,
          student_code: res.student_code as string | null,
        });
        setCustomPassword("");
      }
    } finally {
      setResetting(false);
    }
  }

  async function copyPassword() {
    if (!result) return;
    try {
      await navigator.clipboard.writeText(result.password);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {
      // Clipboard can be blocked; the password is on screen anyway.
    }
  }

  return (
    <div className="space-y-4">
      <Card className="border-zinc-800 bg-zinc-900/50">
        <CardHeader>
          <CardTitle className="text-white text-lg flex items-center gap-2">
            <KeyRound className="h-5 w-5 text-violet-400" />
            Reset a student password
          </CardTitle>
          <CardDescription className="text-zinc-400">
            Sets a new password without sending any email. Search by student code or name, then give the new password to the student. They can change it later in Settings.
          </CardDescription>
        </CardHeader>
        <CardContent className="space-y-4">
          <form onSubmit={handleSearch} className="flex flex-col sm:flex-row gap-2">
            <Input
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder="Student code (e.g. 82613992) or name"
              className="bg-zinc-950 border-zinc-700 text-white"
            />
            <Button type="submit" disabled={searching || query.trim().length < 2} className="bg-violet-600 hover:bg-violet-700 text-white shrink-0">
              {searching ? <Loader2 className="h-4 w-4 animate-spin mr-2" /> : <Search className="h-4 w-4 mr-2" />}
              Search
            </Button>
          </form>

          {error && (
            <div className="p-3 rounded-lg bg-red-500/10 border border-red-500/20 text-red-400 text-sm flex items-start gap-2">
              <AlertCircle className="h-4 w-4 shrink-0 mt-0.5" />
              <div>{error}</div>
            </div>
          )}

          {searched && results.length === 0 && !searching && !error && (
            <p className="text-zinc-500 text-sm">No student matched that code or name.</p>
          )}

          {results.length > 0 && (
            <div className="divide-y divide-zinc-800 rounded-lg border border-zinc-800 overflow-hidden">
              {results.map((s) => (
                <button
                  key={s.student_code}
                  type="button"
                  onClick={() => {
                    setSelected(s);
                    setResult(null);
                    setError(null);
                  }}
                  className={`w-full text-left px-3 py-2 flex items-center justify-between gap-3 transition-colors ${
                    selected?.student_code === s.student_code ? "bg-violet-600/15" : "hover:bg-zinc-800/60"
                  }`}
                >
                  <div className="min-w-0">
                    <p className="text-zinc-100 text-sm truncate">{s.name}</p>
                    <p className="text-zinc-500 text-xs font-mono">{s.student_code}</p>
                  </div>
                  <span className={`text-xs shrink-0 ${s.user_id ? "text-emerald-400" : "text-zinc-500"}`}>
                    {s.user_id ? s.email || "account linked" : "no account yet"}
                  </span>
                </button>
              ))}
            </div>
          )}

          {selected && (
            <div className="space-y-3 p-3 rounded-lg bg-zinc-950/60 border border-zinc-800">
              <div className="text-sm text-zinc-300">
                Selected: <span className="text-white font-medium">{selected.name}</span>{" "}
                <span className="text-zinc-500 font-mono">({selected.student_code})</span>
              </div>

              {!selected.user_id ? (
                <p className="text-amber-400 text-sm flex items-start gap-2">
                  <AlertCircle className="h-4 w-4 shrink-0 mt-0.5" />
                  This student has not created an account yet, so there is no password to reset.
                </p>
              ) : (
                <>
                  <label className="flex items-center gap-2 text-sm text-zinc-300">
                    <input
                      type="checkbox"
                      checked={useCustom}
                      onChange={(e) => setUseCustom(e.target.checked)}
                      className="accent-violet-600"
                    />
                    Set my own temporary password instead of generating one
                  </label>

                  {useCustom && (
                    <div className="space-y-1">
                      <Label className="text-zinc-400 text-xs">Temporary password (at least 8 characters)</Label>
                      <Input
                        value={customPassword}
                        onChange={(e) => setCustomPassword(e.target.value)}
                        placeholder="e.g. Student2026"
                        className="bg-zinc-950 border-zinc-700 text-white font-mono"
                      />
                    </div>
                  )}

                  <Button
                    onClick={handleReset}
                    disabled={resetting || (useCustom && customPassword.trim().length < 8)}
                    className="bg-gradient-to-r from-violet-600 to-indigo-600 hover:from-violet-700 hover:to-indigo-700 text-white"
                  >
                    {resetting ? <Loader2 className="h-4 w-4 animate-spin mr-2" /> : <RefreshCw className="h-4 w-4 mr-2" />}
                    {resetting ? "Resetting..." : "Reset password"}
                  </Button>
                </>
              )}
            </div>
          )}

          {result && (
            <div className="p-4 rounded-lg bg-emerald-500/10 border border-emerald-500/25 space-y-2">
              <div className="flex items-center gap-2 text-emerald-400 text-sm font-medium">
                <CheckCircle className="h-4 w-4" />
                Password reset. Copy it now, it will not be shown again.
              </div>
              <div className="flex items-center gap-2">
                <code className="px-3 py-2 rounded bg-zinc-950 border border-zinc-700 text-white font-mono text-lg tracking-wider select-all">
                  {result.password}
                </code>
                <Button size="sm" variant="outline" onClick={copyPassword} className="border-zinc-700 text-zinc-300 hover:bg-zinc-800">
                  {copied ? <CheckCircle className="h-4 w-4 mr-1 text-emerald-400" /> : <Copy className="h-4 w-4 mr-1" />}
                  {copied ? "Copied" : "Copy"}
                </Button>
              </div>
              <p className="text-zinc-400 text-xs">
                {result.email ? `Account: ${result.email}` : "Account linked to this code"}
                {result.student_code ? ` · code ${result.student_code}` : ""}
                {" · "}Send it to the student, and ask them to change it in Settings.
              </p>
            </div>
          )}
        </CardContent>
      </Card>
    </div>
  );
}
