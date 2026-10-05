from sage.all import *
from random import randint, choice, shuffle

class Generator(BaseGenerator):
    def data(self):
        x = var('x')
        
        pool = list(range(-6, 7))
        shuffle(pool)
        
        D_roots = sorted([pool.pop(), pool.pop()])
        
        while True:
            b = choice([1, 2, 3, -1, -2, -3])
            c = choice([i for i in range(-7, 8) if i != 0])
            if b * D_roots[0] + c != 0 and b * D_roots[1] + c != 0:
                break
                
        N_poly_exp = b * x + c
        D_poly = (x - D_roots[0]) * (x - D_roots[1])
        D_poly_exp = expand(D_poly)
        
        def fmt_factored(coef, roots):
            res = ""
            if coef == -1: 
                res += "-"
            elif coef != 1: 
                res += str(coef)
            
            for r in sorted(list(roots)):
                if r == 0:
                    res += "x"
                elif r > 0:
                    res += rf"(x - {r})"
                else:
                    res += rf"(x + {-r})"
            return res if res else str(coef)

        N_factored_tex = latex(N_poly_exp)
        D_factored_tex = fmt_factored(1, D_roots)
        
        f_expr = rf"\dfrac{{{latex(N_poly_exp)}}}{{{latex(D_poly_exp)}}}"
        f_fact = rf"\dfrac{{{N_factored_tex}}}{{{D_factored_tex}}}"
        
        domain_ans = ", ".join([rf"x \neq {r}" for r in D_roots])
        hole_ans = r"\text{none}"
        va_ans = ", ".join([rf"x = {r}" for r in D_roots])
        ha_ans = r"y = 0"
        oa_ans = r"\text{none}"
        
        if 0 in D_roots:
            y_int_ans = r"\text{none}"
        else:
            y_int = QQ(c) / QQ(D_roots[0] * D_roots[1])
            y_int_ans = rf"\left(0, {latex(y_int)}\right)"
            
        x_int_ans = rf"\left({latex(-QQ(c) / QQ(b))}, 0\right)"
        
        return {
            "f_expr": f_expr,
            "f_fact": f_fact,
            "domain_ans": domain_ans,
            "hole_ans": hole_ans,
            "va_ans": va_ans,
            "ha_ans": ha_ans,
            "oa_ans": oa_ans,
            "y_int_ans": y_int_ans,
            "x_int_ans": x_int_ans
        }