# Student Information System Database

A PostgreSQL database project modeling the core data and operations of a student information system. It includes relational tables, sample records, PL/pgSQL functions and stored procedures, reporting views, and manual SQL examples.

This repository focuses on the **database layer**; it does not include a web interface or REST API.

## Technologies

- PostgreSQL
- SQL
- PL/pgSQL
- pgAdmin or psql for running scripts

## Database Model

| Table | Purpose |
| --- | --- |
| `bolumler` | Academic departments |
| `ogretmenler` | Instructors and their departments |
| `ogrenciler` | Students and their departments |
| `dersler` | Courses, credits, and assigned instructors |
| `ogrenci_dersleri` | Student course enrollments, exam grades, years, and semesters |

Primary and foreign keys define relationships between the tables. Deleting a student cascades to that student's enrollment records.

SQL identifiers are retained in Turkish to match the original implementation.

## Implemented Logic

- **Letter grades:** `fn_harf_notu_hesapla` calculates a weighted score using 40% midterm and 60% final.
- **Pass/fail status:** `fn_ders_gecme_durumu` returns `Geçti` when the weighted score is at least 50 and the final grade is greater than 45; otherwise it returns `Kaldı`.
- **Course enrollment:** `sp_ogrenci_derse_kayit` inserts an enrollment after checking whether the student already has a record for that course.
- **Grade entry:** `sp_not_girisi` checks non-null input grades against the 0–100 range before updating an enrollment.
- **Transcript view:** `view_transkript` combines student, course, grade, and semester information.
- **Department course view:** `view_bolum_ders_listesi` is intended to list courses and instructors by department; see the known issues below.
- **Query examples:** joins, student counts by department, and weighted course averages.

### Letter Grade Thresholds

| Weighted score | Grade |
| --- | --- |
| 90 or above | AA |
| 80 to below 90 | BA |
| 70 to below 80 | BB |
| 60 to below 70 | CB |
| 50 to below 60 | CC |
| 40 to below 50 | DC |
| Below 40 | FF |

## Repository Contents

| File | Contents |
| --- | --- |
| [Schema.sql](Schema.sql) | Tables, primary/foreign keys, nullable-grade adjustments, and a data-reset statement |
| [data.sql](data.sql) | Sample records and example update/delete operations |
| [logic.sql](logic.sql) | Grade functions and enrollment/grade-entry procedures |
| [views.sql](views.sql) | Transcript and department-course views |
| [test_queries.sql](test_queries.sql) | Manual query and procedure examples; not an automated test suite |
| [Bitirme Projesi Raporu.pdf](Bitirme%20Projesi%20Raporu.pdf) | Original project report |

## Getting Started

Use a **new, disposable PostgreSQL database** for this educational project.

> **Warning:** `Schema.sql` contains `TRUNCATE ... RESTART IDENTITY CASCADE`, which removes data from the listed tables and may affect dependent tables. Do not run it against a database containing important data. The scripts are not designed for repeated execution on an existing schema.

1. Clone the repository:

   ```bash
   git clone https://github.com/hasretenginrr/student-information-system-db.git
   cd student-information-system-db
   ```

2. Create an empty database, for example `student_information_system`, using your PostgreSQL client.
3. Review and resolve the script issues listed below before attempting a complete setup.
4. Run the scripts in this order in the new database:

   1. `Schema.sql`
   2. `data.sql`
   3. `logic.sql`
   4. `views.sql`

5. Run selected examples from `test_queries.sql` individually. Its procedure calls modify data and may fail on repeated execution due to the duplicate-enrollment check.

The sample data assumes fresh, sequential IDs starting at 1. `data.sql` also updates one student and deletes another.

## Usage Examples

After the setup issues are resolved and the scripts have been loaded:

### Retrieve a student transcript

```sql
SELECT *
FROM view_transkript
WHERE ogrenci_no = '1002';
```

### Calculate a letter grade

```sql
SELECT fn_harf_notu_hesapla(70, 80);
-- Expected: BB (weighted score: 76)
```

### Check pass/fail status

```sql
SELECT fn_ders_gecme_durumu(70, 80);
-- Expected: Geçti
```

### Update grades

This example modifies the enrollment with ID 1:

```sql
CALL sp_not_girisi(1, 75, 90);
```

## Current Status and Known Issues

This is an educational database project. The following observations come from source review; the SQL scripts have not been executed as part of this documentation update.

- **Script syntax:** `logic.sql` and `test_queries.sql` contain bullet characters outside SQL comments. These must be removed or commented out. Function/procedure definitions in `logic.sql` also need terminating semicolons after their closing `$$` delimiters.
- **Department view join:** `views.sql` joins `b.bolum_id = o.ogretmen_id`; the department relationship should use `b.bolum_id = o.bolum_id`.
- **Instructor example join:** one query in `test_queries.sql` uses `d.ogretmen_id = o.bolum_id`; it should join on `d.ogretmen_id = o.ogretmen_id`.
- **Retakes:** the enrollment procedure rejects any existing student/course pair, regardless of year or semester. The sample data includes a retake, so this policy needs to be made consistent.
- **Missing grades:** the current functions fall through to `FF` or `Kaldı` when a grade is null, rather than reporting an ungraded result.
- **Validation scope:** grade-range validation is implemented in the procedure, not as table-level constraints. Direct SQL writes can bypass it.
- **Testing:** the repository contains manual examples, not automated assertions or CI checks.

## Türkçe Özet

Bu proje, öğrenci bilgi sisteminin veritabanı katmanını PostgreSQL ve PL/pgSQL ile modeller. Bölüm, öğretmen, öğrenci, ders ve ders kayıt tablolarını; not hesaplama fonksiyonlarını; ders kaydı ve not girişi prosedürlerini; transkript görünümünü ve örnek sorguları içerir.

Web arayüzü veya REST API içermez. Kurulum için boş bir deneme veritabanı kullanılmalıdır. `Schema.sql` veri silen bir `TRUNCATE` komutu içerir. Mevcut sözdizimi ve JOIN sorunları yukarıdaki **Current Status and Known Issues** bölümünde açıklanmıştır.
