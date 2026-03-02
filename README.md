# Legacy Spring MVC CRUD — Learning Project

A throwaway project to get hands-on with the legacy stack you'll encounter in Japanese SES work.

## Project structure

Everything lives in the project root (flat layout). There are no `src/main/java` or `src/main/webapp` folders.

```
LegacyProject/
├── .vscode/              # Editor settings
├── target/               # Maven build output (generated)
├── applicationContext.xml   # Root Spring + datasource
├── dispatcher-servlet.xml   # Spring MVC config
├── pom.xml               # Maven + Tomcat 7 plugin
├── web.xml               # Servlet entry point
├── UserController.java   # Controller
├── UserRepository.java   # MyBatis mapper interface
├── UserService.java      # Service
├── UserMapper.xml        # MyBatis SQL
├── userList.jsp          # List view
├── userForm.jsp          # Add/Edit form
└── README.md
```

**In Cursor:** If you don’t see this in the sidebar, open the folder: **File → Open Folder** → choose `LegacyProject`. Toggle the Explorer with **Ctrl+Shift+E** (or **View → Explorer**).

## Stack
- Spring MVC 5 (no Boot) — XML config
- MyBatis — same as you know
- JSP + JSTL — the legacy frontend
- jQuery AJAX — the legacy async
- H2 in-memory DB — no setup required

## How to Run

### Prerequisites
- Java 11+
- Maven

### Run
```bash
mvn tomcat7:run
```

Open: http://localhost:8080/users

That's it. H2 creates the database in memory, seeds 3 users automatically.

---

## What to Try

1. **List page** — see `c:forEach` loop rendering users from the controller Model
2. **Add a user** — see how `@ModelAttribute` binds the form to `UserForm`
3. **Edit a user** — same JSP, different action. See how `c:choose` handles both
4. **Delete** — watch the jQuery `$.ajax()` call in browser DevTools Network tab. Compare to `fetch()`.
5. **Break things** — change the XML config and see what explodes

---

## File Map (what maps to what in Spring Boot)

| Legacy File | Spring Boot Equivalent |
|---|---|
| `web.xml` | `@SpringBootApplication` main() |
| `applicationContext.xml` | `@Configuration` + `application.properties` datasource |
| `dispatcher-servlet.xml` | Spring MVC auto-config + `WebMvcConfigurer` |
| `UserRepository.java` | Same `@Mapper` interface |
| `UserMapper.xml` | Same MyBatis XML |
| `UserService.java` | Identical `@Service` |
| `UserController.java` | `@Controller` (not `@RestController`) |
| `userList.jsp` | React component / Thymeleaf template |
| `${users}` in JSP | Props / Thymeleaf `th:each` |
| `c:forEach` | `.map()` in JSX |
| `$.ajax()` | `fetch()` |

---

## The One Big Concept

Spring Boot didn't invent anything. It just automated the XML config.
Every annotation you use in Spring Boot works identically here — 
you just have to wire it manually in XML first.
