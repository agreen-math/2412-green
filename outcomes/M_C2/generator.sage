from sage.all import *
from random import randint
import math

class Generator(BaseGenerator):
    def data(self):
        found = False
        while not found:
            # 1. Transformations (Restricted to pure shifts; dilations and reflections are omitted)
            H = randint(-6, 6)
            while H == 0: 
                H = randint(-6, 6)
                
            K = randint(-6, 6)
            while K == 0: 
                K = randint(-6, 6)
                
            # 2. Visibility Check: Ensure a minimum of three integer coordinates appear within the grid boundaries.
            # For f(x) = sqrt(x - H) + K, integer coordinates occur when (x - H) is a perfect square.
            visible_points = 0
            for sq in [0, 1, 4, 9, 16, 25]:
                x_val = H + sq
                if x_val < -10 or x_val > 10:
                    continue
                y_val = math.sqrt(sq) + K
                if -10 <= y_val <= 10:
                    visible_points += 1
            
            if visible_points >= 3:
                found = True
            
        # 3. Format Expression
        if H > 0:
            inner_str = rf"x - {H}"
        else:
            inner_str = rf"x + {abs(H)}"
            
        func_part = rf"\sqrt{{{inner_str}}}"
            
        if K > 0:
            k_str = rf" + {K}"
        else:
            k_str = rf" - {abs(K)}"
            
        expr = rf"{func_part}{k_str}"
        
        # 4. Table Answers
        h_ref_ans = "NO"
        h_dil_ans = "1"
        
        if H > 0:
            h_trans_dist = rf"{H}"
            h_trans_dir = "RIGHT"
        else:
            h_trans_dist = rf"{abs(H)}"
            h_trans_dir = "LEFT"
            
        v_ref_ans = "NO"
        v_dil_ans = "1"
        
        if K > 0:
            v_trans_dist = rf"{K}"
            v_trans_dir = "UP"
        else:
            v_trans_dist = rf"{abs(K)}"
            v_trans_dir = "DOWN"

        # 5. TikZ Graphing Setup
        grid_setup = r"""
            \draw[step=1cm, black!60] (-10,-10) grid (10,10);
            \draw[very thick, <->] (-10.5,0) -- (10.5,0);
            \draw[very thick, <->] (0,-10.5) -- (0,10.5);
        """
        
        # --- Blank Graph ---
        graph_blank = r"\begin{tikzpicture}[scale=0.39,>=triangle 45]" + grid_setup + r"\end{tikzpicture}"
        
        # --- Solution Graph ---
        graph_sol = r"\begin{tikzpicture}[scale=0.39,>=triangle 45]" + grid_setup
        graph_sol += r"\clip (-10.5,-10.5) rectangle (10.5,10.5);"
        
        # Calculate safe domain boundaries to prevent TikZ from evaluating square roots of negative numbers.
        domain_start = H
        domain_end = 10.5
        
        # TikZ pgfmath evaluated function
        trans_func_tikz = rf"sqrt(\x - ({H})) + ({K})"
            
        graph_sol += rf"\draw[blue, very thick, samples=100, domain={domain_start}:{domain_end}, smooth] plot (\x, {{{trans_func_tikz}}});"
        graph_sol += r"\end{tikzpicture}"

        return {
            "expr": expr,
            "h_ref": h_ref_ans,
            "h_dil": h_dil_ans,
            "h_dist": h_trans_dist,
            "h_dir": h_trans_dir,
            "v_ref": v_ref_ans,
            "v_dil": v_dil_ans,
            "v_dist": v_trans_dist,
            "v_dir": v_trans_dir,
            "graph_blank": graph_blank,
            "graph_sol": graph_sol
        }