# api-src: Your Own Laravel Files

`api-src/` holds the files you submit. `setup.sh` creates a fresh Laravel project in
`code/laravel/` and copies these files into it (the same pattern as Module 2's `run1-5.sh` and
Module 3's `run1-5-docker.sh`).

Use `code/laravel/` as your working area: you may run `php artisan make:...` there. Copy every
completed controller, model, route, migration, seeder, and test client to its matching path in
`api-src/`, then rerun `bash setup.sh` to verify it. Files left only in generated `laravel/` are
not submitted and are absent from a fresh setup.

A finished submission has this layout (this example contains only the marked files):

```
api-src/
├── app/
│   ├── Http/Controllers/Api/
│   │   ├── AuthController.php        (stub in this example)
│   │   └── <YourResource>Controller.php
│   └── Models/
│       └── <YourModel>.php
├── database/
│   ├── migrations/
│   │   └── <timestamp>_create_<table>_table.php
│   └── seeders/
│       ├── <YourModel>Seeder.php
│       └── UserSeeder.php
├── routes/
│   └── api.php                       (stub in this example)
└── public/
    └── test_client.html              (stub in this example)
```

Keep the list of copied files in `setup.sh` in sync with this folder.
