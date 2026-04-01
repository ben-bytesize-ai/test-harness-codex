# Codex 활용 가이드 (모노레포 + 하네스 엔지니어링)

작성 기준일: 2026-04-01  
기준 시점: 2026년 3월 공개 정보 + 현재 Codex 세션에서 확인 가능한 기능

## 1) 목표: 하네스 엔지니어링으로 모노레포 개발 품질 고정

여기서 하네스 엔지니어링은 `요구사항 -> 코드 생성 -> 검증 -> 리뷰 -> 배포`를 반복 가능한 실행 하네스로 고정하는 방식입니다.

모노레포에선 아래 4개 하네스를 먼저 고정하면 Codex 에이전트 효율이 크게 올라갑니다.

1. `Spec Harness`: PRD/ADR/Task 템플릿을 강제해 프롬프트 입력 품질 표준화
2. `Build Harness`: 패키지별 빌드/테스트/린트 명령을 루트에서 일관 실행
3. `Quality Harness`: 테스트/정적분석/보안 스캔 실패 시 머지 차단
4. `Release Harness`: 변경 범위 기반 릴리즈 노트/버전/배포 자동화

## 2) Codex 기능 (2026년 3월 기준 요약)

공식 공개 기준으로 확인되는 핵심 기능:

1. 멀티 에이전트 병렬 작업 + 스레드 단위 컨텍스트 분리
2. 워크트리 기반 격리 작업(동일 저장소 충돌 최소화)
3. Skills(지시+리소스+스크립트 번들) 생성/재사용
4. Automations(스케줄 기반 백그라운드 작업)
5. 승인 기반 권한 모델(샌드박스 + 고권한 명령 승인)
6. Codex 앱/CLI/IDE/웹 연동 사용
7. 모델 선택 및 reasoning effort(저비용~고추론) 운영

추가로 2026-03 공개 자료에서는 GPT-5.4 계열/mini를 활용한 서브에이전트 분업 패턴이 명시되어 있습니다.

## 3) 모델 선택 기준: GPT-5.3-Codex vs GPT-5.4

핵심 판단 기준은 `정확도/도구활용/긴 작업` vs `비용/속도`입니다.

1. `GPT-5.4` 권장 상황
- 아키텍처 설계, 대규모 리팩터링, 장기 멀티스텝 작업
- 도구 호출/문서/스프레드시트/멀티모달이 섞이는 업무
- 최종 의사결정(merge 직전 판단, 복합 디버깅)

2. `GPT-5.3-Codex` 권장 상황
- 코드 중심의 반복 수정(중간 난이도)
- 비용 민감한 대량 태스크 처리
- 구현 워커(서브태스크) 역할

실무 권장 패턴은 `GPT-5.4(리드/검증) + GPT-5.3-Codex(실행)` 조합입니다.

## 4) Reasoning effort 운영 Best Practice

`low / medium / high / xhigh`는 문제 난도와 실패 비용으로 선택합니다.

1. `low`
- 단순 수정, 형식 변환, 반복 작업
- 실패 비용 낮고 속도 우선일 때

2. `medium` (기본값 권장)
- 일반 기능 개발, 버그 수정, 테스트 보완
- 대부분의 일상 개발 태스크

3. `high`
- 트랜잭션/동시성/상태 전이 등 논리 복잡도 높은 코드
- 설계 변경이 동반되는 기능 작업

4. `xhigh`
- 아키텍처 결정, 대규모 마이그레이션, 릴리즈 블로커 이슈
- 잘못되면 복구 비용이 큰 고위험 태스크

운영 규칙:

1. 초안은 `medium`으로 시작
2. 실패 원인이 추론 부족이면 `high`로 상승
3. 최종 검증 또는 고위험 의사결정만 `xhigh`
4. 단순 반복은 다시 `low`로 내려 비용 최적화

## 5) 현재 폴더에서 바로 쓰는 실행안 (모노레포 시작)

아래처럼 Codex 에이전트를 역할 분리해서 쓰면 효율이 좋습니다.

1. `Lead Agent (GPT-5.4, medium/high)`
- 루트 구조 설계 (`apps/`, `packages/`, `tooling/`, `docs/`)
- 공통 규칙(린트/테스트/CI) 결정
- 작업 배분/최종 통합

2. `Worker Agent A (GPT-5.3-Codex, medium)`
- `apps/*` 초기 스캐폴딩 및 개발

3. `Worker Agent B (GPT-5.3-Codex, medium)`
- `packages/*` 공통 라이브러리/SDK 구축

4. `Review Agent (GPT-5.4, high)`
- 리그레션/보안/테스트 누락 중심 리뷰

5. `Automation`
- 매일 CI 실패 요약
- 변경 패키지 기준 테스트/릴리즈 노트 자동 초안

## 6) Codex 기능 최대 활용 체크리스트

1. 스킬을 저장소에 버전관리(`.codex/skills`)해서 팀 공통 재현성 확보
2. 에이전트별 책임 경계를 파일/디렉토리 단위로 명확히 분리
3. 병렬 작업은 항상 비중복 write scope로 분해
4. PR 전 리뷰 에이전트를 별도 실행해 결함 탐지 집중
5. 반복 업무는 Automations로 이관해 개발 집중 시간 확보
6. 모델/effort 선택 기준을 팀 규칙으로 문서화

## 7) 참고 링크 (공식)

1. Introducing the Codex app (2026-02-02, 2026-03-04 업데이트)  
https://openai.com/index/introducing-the-codex-app/
2. Introducing GPT-5.4 (2026-03-05)  
https://openai.com/index/introducing-gpt-5-4/
3. Codex rate card (모델별 평균 크레딧 가이드)  
https://help.openai.com/en/articles/20001106-codex-rate-card
4. Introducing GPT-5.4 mini and nano (서브에이전트/분업 문맥)  
https://openai.com/index/introducing-gpt-5-4-mini-and-nano/

---

원하시면 다음 단계로, 이 폴더에 실제 `모노레포 초기 구조 + Codex용 스킬/자동화 초안`까지 바로 생성해드릴 수 있습니다.
