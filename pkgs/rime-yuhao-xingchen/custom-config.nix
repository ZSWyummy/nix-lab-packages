# 这是 rime-yuhao-xingchen 的 customConfig 完整模板，来自上游 custom/*.custom.yaml。
# 用法（按需删减不需要的键）：
#   customConfig = import (inputs.nix-lab-packages.packages.${system}.rime-yuhao-xingchen.customConfigFile);
# 也可以复制本文件到自己的配置里修改。
{
  # --- yustar.custom.yaml ---
  yustar = {
    "schema/name" = "宇浩·星陳";  # 方案名
    "menu/page_size" = 9;  # 每頁候選數量
    "style/horizontal" = true;  # 橫排候選欄
    "style/inline_preedit" = false;  # 候選欄内置於輸入界面
    "style/preedit_type" = "composition";  # 候選顯示字母(composition)还是候選(preview)
    "style/inline_candidate" = false;  # MacOs 候選顯示字母(false)还是候選(true)
    "style/layout/margin_x" = -1;  # 關閉候選欄 Windows
    "style/alpha" = 0.01;  # 隱藏候選欄 Mac
    "speller/auto_select" = true;  # 四碼唯一自動上屏
    "switches/@0/reset" = 2;  # [原始排序, 常用字先, 簡化字先, 傳統字先]
    "switches/@1/reset" = 1;  # [全漢字, 常用字, 簡化字, 傳統字]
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
      "selected_chars" = "束嫌存猪炸暑睹睛只另乘津糊袍饱書諸后掏眨壓緒";  # 後置漢字
      "max_index" = 3;  # 最大後置位置
    };
  };
  # --- yustar_sc.custom.yaml ---
  yustar_sc = {
    "schema/name" = "宇浩·星陈·大陆简体";  # 方案名
    "menu/page_size" = 9;  # 每頁候選數量
    "style/horizontal" = true;  # 橫排候選欄
    "style/inline_preedit" = false;  # 候選欄内置於輸入界面
    "style/preedit_type" = "composition";  # 候選顯示字母(composition)还是候選(preview)
    "style/inline_candidate" = false;  # MacOs 候選顯示字母(false)还是候選(true)
    "style/layout/margin_x" = -1;  # 關閉候選欄 Windows
    "style/alpha" = 0.01;  # 隱藏候選欄 Mac
    "speller/auto_select" = true;  # 四碼唯一自動上屏
    "switches/@0/reset" = 2;  # [原始排序, 常用字先, 簡化字先]
    "switches/@1/reset" = 1;  # [全漢字, 常用字, 簡化字]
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
      "selected_chars" = "束嫌存猪炸暑睹睛只另乘津糊袍饱書諸后掏眨壓緒";  # 後置漢字
      "max_index" = 3;  # 最大後置位置
    };
  };
  # --- yustar_tw.custom.yaml ---
  yustar_tw = {
    "schema/name" = "宇浩·星陳·臺灣正體";  # 方案名
    "menu/page_size" = 9;  # 每頁候選數量
    "style/horizontal" = true;  # 橫排候選欄
    "style/inline_preedit" = false;  # 候選欄内置於輸入界面
    "style/preedit_type" = "composition";  # 候選顯示字母(composition)还是候選(preview)
    "style/inline_candidate" = false;  # MacOs 候選顯示字母(false)还是候選(true)
    "style/layout/margin_x" = -1;  # 關閉候選欄 Windows
    "style/alpha" = 0.01;  # 隱藏候選欄 Mac
    "speller/auto_select" = true;  # 四碼唯一自動上屏
    "switches/@0/reset" = 2;  # [原始排序, 常用字先, 傳統字先]
    "switches/@1/reset" = 1;  # [全漢字, 常用字, 傳統字]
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
      "selected_chars" = "束嫌存猪炸暑睹睛只另乘津糊袍饱書諸后掏眨壓緒";  # 後置漢字
      "max_index" = 3;  # 最大後置位置
    };
  };
}
