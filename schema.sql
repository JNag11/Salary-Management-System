CREATE TABLE departments (
    department_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE employees (
    employee_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    base_salary NUMERIC(12, 2) NOT NULL CHECK (base_salary >= 0),
    active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE payroll (
    payroll_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    pay_period DATE NOT NULL,
    bonus NUMERIC(12, 2) NOT NULL DEFAULT 0 CHECK (bonus >= 0),
    deductions NUMERIC(12, 2) NOT NULL DEFAULT 0 CHECK (deductions >= 0),
    paid_at TIMESTAMP,
    UNIQUE (employee_id, pay_period)
);

CREATE VIEW payroll_summary AS
SELECT e.employee_id, e.first_name, e.last_name, p.pay_period,
       e.base_salary, p.bonus, p.deductions,
       e.base_salary + p.bonus - p.deductions AS net_salary,
       p.paid_at
FROM employees e
JOIN payroll p ON p.employee_id = e.employee_id;
