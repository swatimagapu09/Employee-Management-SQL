-- Insert departments
INSERT INTO Department VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance');

-- Insert employees
INSERT INTO Employee VALUES
(101, 'Alice', 'F', '2019-01-15', 1, NULL, 50000),
(102, 'Bob', 'M', '2020-02-20', 2, 101, 60000),
(103, 'Charlie', 'M', '2021-03-10', 2, 101, 55000),
(104, 'Diana', 'F', '2018-07-05', 3, 101, 70000),
(105, 'Eve', 'F', '2022-08-12', 2, 102, 45000);

-- Insert salary history
INSERT INTO SalaryHistory VALUES
(1, 102, 55000, 60000, '2021-05-01'),
(2, 103, 50000, 55000, '2021-06-01'),
(3, 104, 65000, 70000, '2020-12-01');
