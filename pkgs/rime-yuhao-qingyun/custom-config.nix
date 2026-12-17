# 这是 rime-yuhao-qingyun 的 customConfig 完整模板，来自上游 custom/*.custom.yaml。
# 用法（按需删减不需要的键）：
#   customConfig = import (inputs.nix-lab-packages.packages.${system}.rime-yuhao-qingyun.customConfigFile);
# 也可以复制本文件到自己的配置里修改。
{
  # --- yujoy.custom.yaml ---
  yujoy = {
    "schema/name" = "卿雲爛兮";  # 方案名
    "menu/page_size" = 9;  # 每頁候選數量
    "style/horizontal" = true;  # 橫排候選欄
    "style/inline_preedit" = false;  # 候選欄内置於輸入界面
    "style/preedit_type" = "composition";  # 候選顯示字母(composition)还是候選(preview)
    "style/inline_candidate" = false;  # MacOs 候選顯示字母(false)还是候選(true)
    "style/layout/margin_x" = -1;  # 關閉候選欄 Windows
    "style/alpha" = 0.01;  # 隱藏候選欄 Mac
    "style/font_face" = "Yuniversus, WenJinMinchoP0-Regular, WenJinMinchoP2-Regular, WenJinMinchoP3-Regular, TH-Tshyn-P0, TH-Tshyn-P1, TH-Tshyn-P2";  # 字體
    "speller/auto_select" = true;  # 四碼唯一自動上屏
    "switches/@0/reset" = 1;  # [平衡字頻, 簡體優先]
    "switches/@1/reset" = 1;  # [原始排序, 常用字優先, 極常用字優先]
    "switches/@2/reset" = 1;  # [全漢字, 常用字, 通规字, 陸繁字]
    "switches/@3/reset" = 1;  # [字詞同出, 全碼出單]
    "switches/@4/reset" = 1;  # [原始排序, 全碼後置]
    "switches/@5/reset" = 1;  # [隱藏注解, 二重注解, 多重註解]
    "switches/@6/reset" = 1;  # [輸入預測, 精確匹配]
    "switches/@7/reset" = 1;  # [简保持, 简转繁]
    "switches/@8/reset" = 1;  # [繁保持, 繁轉簡]
    "switches/@9/reset" = 1;  # [中文, 西文]
    "switches/@10/reset" = 1;  # [半角, 全角]
    "switches/@11/reset" = 1;  # [。，, ．，]
    "yuhao_postpone_full_code/+" = {
      "selected_chars" = "束員员冻凍准";  # 後置漢字
      "max_index" = 3;  # 最大後置位置
    };
  };
  # --- yujoy_fluency.custom.yaml ---
  yujoy_fluency = {
    "schema/name" = "卿雲·全碼連打";  # 方案名
    "menu/page_size" = 9;  # 每頁候選數量
    "style/horizontal" = true;  # 橫排候選欄
    "style/inline_preedit" = false;  # 候選欄内置於輸入界面
    "style/preedit_type" = "composition";  # 候選顯示字母(composition)还是候選(preview)
    "style/inline_candidate" = false;  # MacOs 候選顯示字母(false)还是候選(true)
    "style/layout/margin_x" = -1;  # 關閉候選欄 Windows
    "style/alpha" = 0.01;  # 隱藏候選欄 Mac
    "style/font_face" = "Yuniversus, WenJinMinchoP0-Regular, WenJinMinchoP2-Regular, WenJinMinchoP3-Regular, TH-Tshyn-P0, TH-Tshyn-P1, TH-Tshyn-P2";  # 字體
    "yujoy_full/enable_completion" = false;  # 關閉詞語預測
    "yuhao_auto_select_in_fluency_mode/max_chars" = 8;  # 候選區最大字數(自動上屏)
    "switches/@0/reset" = 1;  # [隱藏注解, 二重注解, 多重註解]
    "switches/@1/reset" = 1;  # [全漢字, 常用字, 通规字, 陸標繁]
    "switches/@2/reset" = 1;  # [简保持, 简转繁]
    "switches/@3/reset" = 1;  # [繁保持, 繁轉簡]
    "switches/@4/reset" = 1;  # [輸入預測, 精確匹配]
    "switches/@5/reset" = 1;  # [中文, 西文]
    "switches/@6/reset" = 1;  # [半角, 全角]
    "switches/@7/reset" = 1;  # [。，, ．，]
    "engine/processors/+" = [
      "fluency_editor"
    ];
    "engine/translators" = [
      "punct_translator"
      "table_translator@yujoy"  # 四碼定長主方案
      "script_translator"  # 常用字連續輸入
      "script_translator@translator_extended"  # 全字集連續輸入
      "script_translator@pinyin"  # 全拼
      "table_translator@yujoy_full"  # 長詞聯想預測輸入
      "lua_translator@*yuhao.yuhao_switch_tr@yuhao_macro"  # 控制臺
    ];
  };
  # --- yujoy_sc.custom.yaml ---
  yujoy_sc = {
    "schema/name" = "卿雲爛兮·大陆简体";  # 方案名
    "menu/page_size" = 9;  # 每頁候選數量
    "style/horizontal" = true;  # 橫排候選欄
    "style/inline_preedit" = false;  # 候選欄内置於輸入界面
    "style/preedit_type" = "composition";  # 候選顯示字母(composition)还是候選(preview)
    "style/inline_candidate" = false;  # MacOs 候選顯示字母(false)还是候選(true)
    "style/layout/margin_x" = -1;  # 關閉候選欄 Windows
    "style/alpha" = 0.01;  # 隱藏候選欄 Mac
    "style/font_face" = "Yuniversus, WenJinMinchoP0-Regular, WenJinMinchoP2-Regular, WenJinMinchoP3-Regular, TH-Tshyn-P0, TH-Tshyn-P1, TH-Tshyn-P2";  # 字體
    "speller/auto_select" = true;  # 四碼唯一自動上屏
    "switches/@0/reset" = 1;  # [原始排序, 常用字優先, 極常用字優先]
    "switches/@1/reset" = 1;  # [全漢字, 常用字, 通规字]
    "switches/@2/reset" = 1;  # [字詞同出, 全碼出單]
    "switches/@3/reset" = 1;  # [原始排序, 全碼後置]
    "switches/@4/reset" = 1;  # [隱藏注解, 二重注解, 多重註解]
    "switches/@5/reset" = 1;  # [輸入預測, 精確匹配]
    "switches/@6/reset" = 1;  # [简保持, 简转繁]
    "switches/@7/reset" = 1;  # [繁保持, 繁轉簡]
    "switches/@8/reset" = 1;  # [中文, 西文]
    "switches/@9/reset" = 1;  # [半角, 全角]
    "switches/@10/reset" = 1;  # [。，, ．，]
    "yuhao_postpone_full_code/+" = {
      "selected_chars" = "束員员冻近寒凍准";  # 後置漢字
      "max_index" = 3;  # 最大後置位置
    };
  };
  # --- yujoy_tw.custom.yaml ---
  yujoy_tw = {
    "schema/name" = "卿雲爛兮·臺灣正體";  # 方案名
    "menu/page_size" = 9;  # 每頁候選數量
    "style/horizontal" = true;  # 橫排候選欄
    "style/inline_preedit" = false;  # 候選欄内置於輸入界面
    "style/preedit_type" = "composition";  # 候選顯示字母(composition)还是候選(preview)
    "style/inline_candidate" = false;  # MacOs 候選顯示字母(false)还是候選(true)
    "style/layout/margin_x" = -1;  # 關閉候選欄 Windows
    "style/alpha" = 0.01;  # 隱藏候選欄 Mac
    "style/font_face" = "Yuniversus, WenJinMinchoP0-Regular, WenJinMinchoP2-Regular, WenJinMinchoP3-Regular, TH-Tshyn-P0, TH-Tshyn-P1, TH-Tshyn-P2";  # 字體
    "speller/auto_select" = true;  # 四碼唯一自動上屏
    "switches/@0/reset" = 1;  # [原始排序, 常用字優先, 極常用字優先]
    "switches/@1/reset" = 1;  # [全漢字, 常用字]
    "switches/@2/reset" = 1;  # [字詞同出, 全碼出單]
    "switches/@3/reset" = 1;  # [原始排序, 全碼後置]
    "switches/@4/reset" = 1;  # [隱藏注解, 二重注解, 多重註解]
    "switches/@5/reset" = 1;  # [輸入預測, 精確匹配]
    "switches/@6/reset" = 1;  # [简保持, 简转繁]
    "switches/@7/reset" = 1;  # [繁保持, 繁轉簡]
    "switches/@8/reset" = 1;  # [中文, 西文]
    "switches/@9/reset" = 1;  # [半角, 全角]
    "switches/@10/reset" = 1;  # [。，, ．，]
    "yuhao_postpone_full_code/+" = {
      "selected_chars" = "束員员冻近寒凍准";  # 後置漢字
      "max_index" = 3;  # 最大後置位置
    };
  };
}
