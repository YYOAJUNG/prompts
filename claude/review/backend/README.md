ㅁ# ✅ Claude Code Review Guide (프로젝트 전역)

## 👀 리뷰 우선순위
1. 보안 (Secrets & 민감 정보)
2. 아키텍처 일관성 (Layered)
3. 객체지향 + 테스트 용이성 (실용)
4. 성능 (N+1, 불필요한 쿼리)
5. 코드 가독성/유지보수성

---

## 📌 리뷰 시 참고해야 할 상세 컨텍스트 문서
- `.claude/backend/ARCHITECTURE.md` → 계층 구조, 모듈 설명
- `.claude/backend/CODING_STANDARDS.md` → 네이밍/구조 규칙/테스트 작성 패턴
- `.claude/backend/SECURITY.md` → 시크릿/보안 가이드
  (Claude, 위 문서들도 컨텍스트로 함께 참고해줘)

---

## ✅ 주요 체크리스트 요약
### Clean Layered Architecture
- Controller → Service → Repository 흐름 유지
- 도메인 로직 위치 적절
- 순환참조/무의미한 abstraction 금지

### 실용 객체지향 & 테스트
- 작은 책임 단위
- private method 테스트 필요시 클래스 분리 허용
- 과도한 인터페이스/추상화 금지

### 보안
- 시크릿/민감정보 노출 여부
- 로깅/예외에 민감 정보 없는지
- 인증/인가 누락 여부

---

## 🔄 PR 리뷰 시 Claude에게 이 방식으로 체크해줘
예시 프롬프트:
> 이 PR에서 아키텍처 레이어 위반, 보안 시크릿 노출, 테스트가 어려운 설계가 있는지 중심으로 리뷰해줘.  
> 필요하면 `.claude/backend/` 이하 문서를 참고해서 판단해줘.