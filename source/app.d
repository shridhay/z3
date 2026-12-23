import z3;
import std.stdio, std.string;

void main() {

    // 1. Configuration and context
    Z3_config cfg = Z3_mk_config();
    Z3_context ctx = Z3_mk_context(cfg);
    Z3_del_config(cfg);

    // 2. Solver
    Z3_solver s = Z3_mk_solver(ctx);
    Z3_solver_inc_ref(ctx, s);

    // 3. Integer variables x and y
    Z3_sort int_sort = Z3_mk_int_sort(ctx);
    Z3_ast x = Z3_mk_const(ctx, Z3_mk_string_symbol(ctx, "x"), int_sort);
    Z3_ast y = Z3_mk_const(ctx, Z3_mk_string_symbol(ctx, "y"), int_sort);

    // 4. Constants
    Z3_ast ten = Z3_mk_int(ctx, 10, int_sort);
    Z3_ast two = Z3_mk_int(ctx, 2, int_sort);

    // 5. Constraints: x + y == 10 and x - y == 2
    Z3_ast[2] args = [x, y];
    Z3_ast eq1 = Z3_mk_eq(ctx, Z3_mk_add(ctx, 2, args.ptr), ten);
    Z3_ast eq2 = Z3_mk_eq(ctx, Z3_mk_sub(ctx, 2, args.ptr), two);

    // 6. Assert
    Z3_solver_assert(ctx, s, eq1);
    Z3_solver_assert(ctx, s, eq2);

    // 7. Check and print the model
    if (Z3_solver_check(ctx, s) == Z3_L_TRUE) {
        Z3_model m = Z3_solver_get_model(ctx, s);
        Z3_model_inc_ref(ctx, m);

        writeln("SAT! Solution:\n", Z3_model_to_string(ctx, m).fromStringz);

        Z3_model_dec_ref(ctx, m);
    } else {
        writeln("UNSAT");
    }

    // 8. Cleanup
    Z3_solver_dec_ref(ctx, s);
    Z3_del_context(ctx);
}
