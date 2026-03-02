package com.example.controller;

import com.example.form.UserForm;
import com.example.model.User;
import com.example.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

/**
 * SPRING BOOT EQUIVALENT: Almost identical.
 *
 * Key differences from what you know:
 * 1. @Controller instead of @RestController — returns VIEW NAMES not JSON
 * 2. Model parameter — how you pass data to JSP (like props to React components)
 * 3. Return strings like "userList" → resolves to /WEB-INF/views/userList.jsp
 * 4. "redirect:/users" — same redirect concept you know
 *
 * The @ResponseBody methods below ARE like @RestController — returns JSON for jQuery AJAX.
 * You'll see both patterns mixed in legacy codebases.
 */
@Controller
@RequestMapping("/users")
public class UserController {

    @Autowired
    private UserService userService;

    /**
     * GET /users — List all users
     * model.addAttribute() = passing data to JSP, like useState/props in React
     * Returns "userList" → Spring finds /WEB-INF/views/userList.jsp
     */
    @GetMapping
    public String list(Model model) {
        model.addAttribute("users", userService.findAll());
        return "userList";
    }

    /**
     * GET /users/new — Show empty form for creating a user
     * Puts an empty form object in model so JSP form fields have something to bind to
     */
    @GetMapping("/new")
    public String newForm(Model model) {
        model.addAttribute("userForm", new UserForm());
        model.addAttribute("action", "create");
        return "userForm";
    }

    /**
     * GET /users/{id}/edit — Show form pre-filled with existing user data
     */
    @GetMapping("/{id}/edit")
    public String editForm(@PathVariable Integer id, Model model) {
        User user = userService.findById(id);
        // Map User → UserForm (in real projects you'd use a mapper library)
        UserForm form = new UserForm();
        form.setId(user.getId());
        form.setName(user.getName());
        form.setEmail(user.getEmail());
        form.setAge(user.getAge());

        model.addAttribute("userForm", form);
        model.addAttribute("action", "edit");
        return "userForm";
    }

    /**
     * POST /users — Create a new user
     * @ModelAttribute binds HTML form fields to UserForm object automatically
     * SPRING BOOT EQUIVALENT: Like @RequestBody but for HTML form submissions (not JSON)
     */
    @PostMapping
    public String create(@ModelAttribute UserForm form) {
        User user = new User();
        user.setName(form.getName());
        user.setEmail(form.getEmail());
        user.setAge(form.getAge());
        userService.create(user);
        return "redirect:/users"; // same redirect you know
    }

    /**
     * POST /users/{id} — Update existing user
     * Note: HTML forms only support GET/POST, not PUT/DELETE.
     * Legacy apps work around this with POST + action param, or hidden fields.
     * This is a key difference from REST APIs you're used to.
     */
    @PostMapping("/{id}")
    public String update(@PathVariable Integer id, @ModelAttribute UserForm form) {
        User user = new User();
        user.setId(id);
        user.setName(form.getName());
        user.setEmail(form.getEmail());
        user.setAge(form.getAge());
        userService.update(user);
        return "redirect:/users";
    }

    /**
     * POST /users/{id}/delete — Delete via jQuery AJAX
     * @ResponseBody makes this return JSON instead of a view name
     * This is the jQuery AJAX endpoint — see userList.jsp for the $.ajax() call
     */
    @PostMapping("/{id}/delete")
    @ResponseBody
    public String delete(@PathVariable Integer id) {
        userService.delete(id);
        return "{\"result\":\"ok\"}"; // raw JSON string — real projects use Jackson properly
    }
}
