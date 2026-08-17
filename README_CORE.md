# Movies Hub — Core/Foundation (Feature 1)

## اللي اتعمل

```
lib/
├── core/
│   ├── constants/api_constants.dart     # TMDB base URL + كل الـ endpoints
│   ├── network/dio_client.dart          # Dio واحد مشترك، بيحول DioException لـ Exceptions بتاعتنا
│   ├── network/network_info.dart        # يشيك الانترنت قبل أي كول
│   ├── error/exceptions.dart            # Exceptions (data layer)
│   ├── error/failures.dart              # Failures (domain/presentation layer)
│   └── usecase/usecase.dart             # abstract class UseCase<Type, Params>
├── features/movies/
│   ├── domain/entities/movie_entity.dart        # الـ Entity اللي كل الشاشات هتشتغل بيه
│   ├── domain/repositories/movies_repository.dart # مثال contract
│   └── data/models/movie_model.dart             # بيحول JSON من TMDB لـ MovieEntity
└── injection_container.dart              # get_it setup (sl = service locator)
```

## اللي محتاج تتشيكه/توافق عليه

1. **API Key**: لازم تعملوا حساب على themoviedb.org وتحطوا الـ key في
   `api_constants.dart` (سطر `apiKey`). واحد بس يعمله ويشاركه في الجروب.

2. **MovieEntity**: ده الشكل النهائي للفيلم اللي هتستخدموه في كل الشاشات
   (`title`, `posterUrl`, `voteAverage`...). لو حد محتاج حقل مش موجود
   (زي `runtime` أو `genres` بالاسم مش الـ id) قولّي أضيفه دلوقتي قبل
   ما تبنوا عليه، عشان محدش يضطر يعدّل من تحت التاني.

3. **كل واحد فيكم هيعمل**:
   - `RemoteDataSource` بتاعته (بيستخدم `DioClient` مش `Dio()` جديد)
   - `RepositoryImpl` بيرجع `Either<Failure, T>` (زي الـ contract في
     `movies_repository.dart`)
   - `UseCase` بيـ extend `UseCase<Type, Params>`
   - يسجلهم في `injection_<feature>.dart` بتاعته، ويناديها من
     `injection_container.dart`

4. **مهم**: محدش يعمل `Dio()` جديد في الفيتشر بتاعته — استخدموا
   `sl<DioClient>()` من الـ injection container عشان الـ interceptors
   والـ error handling يبقوا موحدين.

## الخطوة الجاية (لما تخلصوا features)

أنا (Integration) هربط كل الـ RemoteDataSources بالـ API الحقيقي فعليًا،
وهعمل merge للـ branches، وهتأكد إن الـ DI كله شغال مع بعضه صح.

---
لو في حقل ناقص في `MovieEntity` أو endpoint مش موجود في
`api_constants.dart`، ابعتولي دلوقتي قبل ما تبنوا عليه.
