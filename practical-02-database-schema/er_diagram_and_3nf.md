# Practical 2: Database Schema Design (College Management System)

## 1. Entity-Relationship (ER) Diagram

```mermaid
erDiagram
    DEPARTMENT ||--o{ STUDENT : enrolls
    DEPARTMENT ||--o{ COURSE : offers
    STUDENT ||--o{ ENROLLMENT : registers
    COURSE ||--o{ ENROLLMENT : includes

    DEPARTMENT {
        NUMBER dept_id PK
        VARCHAR2 dept_name
        VARCHAR2 hod_name
    }

    STUDENT {
        NUMBER student_id PK
        VARCHAR2 first_name
        VARCHAR2 last_name
        VARCHAR2 email
        VARCHAR2 phone
        NUMBER dept_id FK
    }

    COURSE {
        NUMBER course_id PK
        VARCHAR2 course_name
        NUMBER credits
        NUMBER dept_id FK
    }

    ENROLLMENT {
        NUMBER enrollment_id PK
        NUMBER student_id FK
        NUMBER course_id FK
        DATE enroll_date
        VARCHAR2 grade
    }
```

## 2. Normalization up to 3NF

### Unnormalized Form (UNF)
`StudentCourse(student_id, student_name, email, dept_id, dept_name, hod_name, {course_id, course_name, credits, enroll_date, grade})`

Repeating group: `{course_id, course_name, credits, enroll_date, grade}`.

### First Normal Form (1NF)
Remove repeating groups and ensure atomic values with a composite primary key `(student_id, course_id)`:

`StudentCourse_1NF(student_id, course_id, first_name, last_name, email, dept_id, dept_name, hod_name, course_name, credits, enroll_date, grade)`

### Second Normal Form (2NF)
Remove partial dependencies on the composite primary key `(student_id, course_id)`:
- `Student_2NF(student_id PK, first_name, last_name, email, dept_id, dept_name, hod_name)`
- `Course_2NF(course_id PK, course_name, credits, dept_id)`
- `Enrollment_2NF(enrollment_id PK, student_id FK, course_id FK, enroll_date, grade)`

### Third Normal Form (3NF)
Remove transitive dependency `student_id -> dept_id -> (dept_name, hod_name)`:
- `Department(dept_id PK, dept_name, hod_name)`
- `Student(student_id PK, first_name, last_name, email, phone, dept_id FK)`
- `Course(course_id PK, course_name, credits, dept_id FK)`
- `Enrollment(enrollment_id PK, student_id FK, course_id FK, enroll_date, grade)`
