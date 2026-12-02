export interface ExamTask {
  id: string;
  points: number;
  title: string;
  prompt: string;
  starter: string;
  reference: string;
  check: string;
  ordered?: boolean;
}

export const SEED_SQL = `
create table departments (
  department_id integer primary key,
  department_name text not null,
  location_id integer
);
insert into departments values
  (10,'Administration',1700),
  (20,'Marketing',1800),
  (50,'Shipping',1500),
  (80,'Sales',2500);

create table employees (
  employee_id integer primary key,
  first_name text,
  last_name text,
  salary real,
  department_id integer references departments(department_id)
);
insert into employees values
  (100,'Steven','King',24000,80),
  (101,'Neena','Kochhar',17000,80),
  (102,'Lex','De Haan',17000,80),
  (103,'Alexander','Hunold',9000,50),
  (104,'Bruce','Ernst',6000,50),
  (105,'David','Austin',4800,50),
  (106,'Valli','Pataballa',4800,20),
  (107,'Diana','Lorentz',4200,20),
  (108,'Nancy','Greenberg',12000,10),
  (109,'Daniel','Faviet',9000,10);
`;


/** Seed used by the DB lab exercises: the employees/departments tables as taught in the section. */
export const LAB_SEED_SQL = `
create table departments (
  department_id integer primary key,
  department_name text not null,
  manager_id integer,
  location_id integer
);
insert into departments values
  (10,'Administration',200,1700),
  (20,'Marketing',201,1800),
  (50,'Shipping',124,1500),
  (80,'Sales',149,2500);

create table employees (
  employee_id integer primary key,
  first_name text,
  last_name text,
  salary real,
  commission_pct real,
  department_id integer references departments(department_id)
);
insert into employees values
  (100,'Steven','King',24000,null,80),
  (101,'Neena','Kochhar',17000,null,80),
  (102,'Lex','De Haan',17000,null,80),
  (103,'Alexander','Hunold',9000,null,50),
  (104,'Bruce','Ernst',6000,null,50),
  (105,'David','Austin',4800,null,50),
  (106,'Valli','Pataballa',4800,null,20),
  (107,'Diana','Lorentz',4200,null,20),
  (108,'Nancy','Greenberg',12000,null,10),
  (109,'Daniel','Faviet',9000,null,10),
  (110,'John','Chen',8200,0.1,80);
`;

export const CREATE_TASKS: ExamTask[] = [
  {
    id: "c1",
    points: 4,
    title: "الجدول الأول — departments",
    prompt:
      "أنشئ جدول departments فيه: department_id (مفتاح أساسي)، department_name (نص ومش null)، location_id (رقم).",
    starter: "CREATE TABLE departments (\n  \n);",
    reference:
      "create table departments (department_id integer primary key, department_name text not null, location_id integer);",
    check: "",
  },
  {
    id: "c2",
    points: 4,
    title: "الجدول التاني — employees",
    prompt:
      "أنشئ جدول employees فيه: employee_id (مفتاح أساسي)، first_name، last_name، salary (رقم عشري)، department_id (رقم وبيشاور على departments).",
    starter: "CREATE TABLE employees (\n  \n);",
    reference:
      "create table employees (employee_id integer primary key, first_name text, last_name text, salary real, department_id integer references departments(department_id));",
    check: "",
  },
];

export const QUERY_TASKS: ExamTask[] = [
  {
    id: "q1",
    points: 2,
    title: "سؤال ١ — WHERE و ORDER BY",
    prompt:
      "اعرض first_name و last_name و salary للموظفين اللي راتبهم أكبر من 10000، مرتبين تنازليًا بالراتب.",
    starter: "SELECT\nFROM employees\n",
    reference:
      "select first_name, last_name, salary from employees where salary > 10000 order by salary desc",
    check: "select first_name, last_name, salary from employees where salary > 10000 order by salary desc",
    ordered: true,
  },
  {
    id: "q2",
    points: 2,
    title: "سؤال ٢ — JOIN",
    prompt:
      "اعرض last_name و department_name لكل موظف، بضم جدولي employees و departments.",
    starter: "SELECT\nFROM employees e\n",
    reference:
      "select e.last_name, d.department_name from employees e join departments d on e.department_id = d.department_id order by e.last_name",
    check: "select e.last_name, d.department_name from employees e join departments d on e.department_id = d.department_id",
  },
  {
    id: "q3",
    points: 2,
    title: "سؤال ٣ — GROUP BY و HAVING",
    prompt:
      "اعرض department_id وعدد الموظفين فيه، للأقسام اللي فيها أكتر من موظفين.",
    starter: "SELECT department_id,\nFROM employees\n",
    reference:
      "select department_id, count(*) from employees group by department_id having count(*) > 1",
    check: "select department_id, count(*) from employees group by department_id having count(*) > 1",
  },
  {
    id: "q4",
    points: 2,
    title: "سؤال ٤ — UPDATE",
    prompt:
      "زوّد رواتب كل الموظفين في القسم 50 بنسبة 10%.",
    starter: "UPDATE employees\n",
    reference: "update employees set salary = salary * 1.1 where department_id = 50",
    check: "select employee_id, salary from employees where department_id = 50 order by employee_id",
    ordered: true,
  },
  {
    id: "q5",
    points: 2,
    title: "سؤال ٥ — DELETE",
    prompt: "احذف الموظفين اللي راتبهم أقل من 5000.",
    starter: "DELETE FROM employees\n",
    reference: "delete from employees where salary < 5000",
    check: "select employee_id, last_name, salary from employees order by employee_id",
    ordered: true,
  },
  {
    id: "q6",
    points: 2,
    title: "سؤال ٦ — INSERT",
    prompt: "أضف قسم جديد: (60, 'IT', 1700).",
    starter: "INSERT INTO departments\n",
    reference: "insert into departments values (60,'IT',1700)",
    check: "select department_id, department_name, location_id from departments order by department_id",
    ordered: true,
  },
];

/** Oracle-flavoured types the students learn, mapped to SQLite. */
export function toSqlite(sql: string): string {
  return (
    sql
      // VARCHAR2(30), VARCHAR2(30 CHAR), VARCHAR(30 BYTE)
      .replace(/\bN?VARCHAR2?\s*\(\s*\d+\s*(?:CHAR|BYTE)?\s*\)/gi, "TEXT")
      .replace(/\bN?VARCHAR2?\b/gi, "TEXT")
      // NUMBER(8,2), NUMBER(10), NUMBER(*,2), NUMBER
      .replace(/\bNUMBER\s*\(\s*(?:\d+|\*)\s*(?:,\s*\d+\s*)?\)/gi, (match) =>
        /,\s*\d+\s*\)/.test(match) ? "REAL" : "INTEGER",
      )
      .replace(/\bNUMBER\b/gi, "REAL")
      .replace(/\b(?:INTEGER|INT|SMALLINT|BIGINT)\b/gi, "INTEGER")
      .replace(/\bDATE\b/gi, "TEXT")
      .replace(/\bSYSDATE\b/gi, "CURRENT_DATE")
      .replace(/\bFROM\s+dual\b/gi, "")
  );
}

export type Row = (string | number | null)[];

export function normalise(rows: Row[]): string[] {
  return rows.map((row) =>
    row
      .map((cell) => {
        if (cell === null || cell === undefined) return "null";
        if (typeof cell === "number") return String(Math.round(cell * 100) / 100);
        const text = String(cell).trim();
        const num = Number(text);
        return Number.isFinite(num) && text !== "" ? String(Math.round(num * 100) / 100) : text.toLowerCase();
      })
      .join("|")
  );
}

export function sameRows(a: Row[], b: Row[], ordered = false): boolean {
  const left = normalise(a);
  const right = normalise(b);
  if (left.length !== right.length) return false;
  if (ordered) return left.every((v, i) => v === right[i]);
  const sortedLeft = [...left].sort();
  const sortedRight = [...right].sort();
  return sortedLeft.every((v, i) => v === sortedRight[i]);
}
