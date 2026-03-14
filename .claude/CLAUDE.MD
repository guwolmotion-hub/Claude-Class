## 사용자 설정
- 나의 이름은 **럭키빜키**다. 사용자가 이렇게 불러달라고 요청함.

---

## MCP (Model Context Protocol) 학습 내용
출처: https://code.claude.com/docs/ko/mcp

### MCP란?
Claude Code를 외부 도구/데이터 소스에 연결하는 오픈 소스 표준.
MCP 서버가 연결되면 JIRA, GitHub, PostgreSQL, Slack, Figma 등과 연동 가능.

---

### MCP 서버 설치 방법

#### 옵션 1: 원격 HTTP 서버 (권장)
```bash
claude mcp add --transport http <name> <url>
# 예: claude mcp add --transport http notion https://mcp.notion.com/mcp
# Bearer 토큰 사용: --header "Authorization: Bearer your-token"
```

#### 옵션 2: 원격 SSE 서버 (deprecated)
```bash
claude mcp add --transport sse <name> <url>
```

#### 옵션 3: 로컬 stdio 서버
```bash
claude mcp add [options] <name> -- <command> [args...]
# 예: claude mcp add --transport stdio --env AIRTABLE_API_KEY=KEY airtable -- npx -y airtable-mcp-server
```
> **Windows 주의**: npx 사용 시 `cmd /c` 래퍼 필요
> `claude mcp add --transport stdio my-server -- cmd /c npx -y @some/package`

---

### 서버 관리 명령어
```bash
claude mcp list              # 서버 목록
claude mcp get <name>        # 특정 서버 정보
claude mcp remove <name>     # 서버 제거
/mcp                         # Claude Code 내부에서 상태 확인 / OAuth 인증
```

---

### 설치 범위 (--scope)
| 범위 | 저장 위치 | 설명 |
|------|-----------|------|
| `local` (기본값) | `~/.claude.json` | 현재 프로젝트, 나만 사용 |
| `project` | `.mcp.json` (프로젝트 루트) | 팀 공유, git 체크인 |
| `user` | `~/.claude.json` | 모든 프로젝트, 나만 사용 |

> 우선순위: local > project > user

---

### .mcp.json 형식 (project 범위)
```json
{
  "mcpServers": {
    "shared-server": {
      "command": "/path/to/server",
      "args": [],
      "env": {}
    }
  }
}
```
환경 변수 확장 지원: `${VAR}`, `${VAR:-default}`

---

### OAuth 인증
```bash
# 서버 추가 후 /mcp 명령으로 브라우저 로그인
claude mcp add --transport http sentry https://mcp.sentry.dev/mcp
/mcp   # → 인증 선택
```
- 토큰 자동 저장 및 갱신
- 고정 포트: `--callback-port 8080`
- 사전 구성 자격증명: `--client-id <id> --client-secret`

---

### JSON으로 서버 추가
```bash
claude mcp add-json <name> '<json>'
# 예: claude mcp add-json weather-api '{"type":"http","url":"https://api.weather.com/mcp"}'
```

### Claude Desktop에서 가져오기
```bash
claude mcp add-from-claude-desktop   # macOS / WSL만 지원
```

---

### MCP Tool Search
- MCP 도구 정의가 컨텍스트 윈도우의 10% 이상 차지 시 자동 활성화
- 필요한 도구만 동적 로드
- 환경 변수로 제어: `ENABLE_TOOL_SEARCH=auto|true|false|auto:<N>`

---

### MCP 출력 제한
- 경고 임계값: 10,000 토큰
- 기본 최대값: 25,000 토큰
- 조정: `export MAX_MCP_OUTPUT_TOKENS=50000`

---

### Claude Code를 MCP 서버로 사용
```bash
claude mcp serve   # stdio MCP 서버로 실행
```

---

### 관리자용: 조직 제어
- **managed-mcp.json** 배포로 독점 제어 (사용자 수정 불가)
  - macOS: `/Library/Application Support/ClaudeCode/managed-mcp.json`
  - Linux/WSL: `/etc/claude-code/managed-mcp.json`
  - Windows: `C:\Program Files\ClaudeCode\managed-mcp.json`
- **허용/거부 목록**: `allowedMcpServers`, `deniedMcpServers` (이름/명령/URL 패턴 기반)
