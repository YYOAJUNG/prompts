## ✅ 아키텍처 리뷰 기준 (Layered Architecture 중심)

### 목표
- 유지보수 가능하고, 모듈 간 결합도를 낮춘 구조
- 과도한 패턴(고도로 복잡한 Hexagonal / Onion / DDD Tactical 패턴)은 지양
- 현실적인 Clean Architecture: **Controller -> Service -> Repository**

### 확인할 것
1. **계층 역할이 명확한가?**
    - Controller: 요청/응답 변환, Validation
    - Service: 비즈니스 로직, 트랜잭션 처리
    - Repository: DB 접근

2. **계층 간 방향성 어기지 않았는가?**
    - Service에서 Controller 호출 ❌
    - Repository에서 Service 호출 ❌

3. **비즈니스 규칙이 Controller/Repository에 섞여 있지 않은가?**

4. **DTO ↔ Domain 분리가 필요한가?**
    - 전송 객체를 Entity 그대로 쓰면 위험한지 판단

5. **부적절한 단방향 의존성/순환 참조 존재 여부**