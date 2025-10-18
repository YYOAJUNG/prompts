## ✅ 보안 리뷰 체크리스트 (Secrets / 민감정보)

### 1. 시크릿/민감 정보 하드코딩 여부
- API 키, DB 비밀번호, AccessToken 등 코드 내 포함 ❌
- application.yml, properties에 직접 값 넣기 ❌
- 반드시 환경변수 or Secret Manager 사용

### 2. 로그/예외에 민감 정보 포함 여부
- 비밀번호 / 토큰 / 주민번호 / 전화번호 출력 ❌
- Exception message에 내부 시스템 정보 포함 ❌

### 3. 인증/인가 누락 여부
- Controller에 @PreAuthorize / 권한 검사 빠진 엔드포인트?
- 내부용 API를 외부가 호출할 수 없는가?

### 4. 입력값 검증
- @Valid, @NotNull 등 적용 여부
- SQL Injection, Path Traversal 등 위험 가능성

### 5. 외부 의존성 버전 보안 취약점
- Spring Boot, Spring Security, Logback, Jackson 최신?
- Dependency Check / OWASP Dependency Track 적용 여부