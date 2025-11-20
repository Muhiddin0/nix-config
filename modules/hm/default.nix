{ pkgs, ... }:

{
  imports = [ ];

  # Hydenix funksiyalarini yoqish
  hydenix.hm.enable = true;

  # --- HYPRLAND SOZLAMALARI ---
  wayland.windowManager.hyprland.settings = {
    
    # "SUPER" tugmasi (Windows knopkasi)
    "$mod" = "SUPER";

    # --- TOUCHPAD VA SICHQONCHA (NATURAL SCROLL) ---
    input = {
      kb_layout = "us";
      
      touchpad = {
        natural_scroll = true;   # <--- MANA SHU SCROLLNI TO'G'RILAYDI
        tap-to-click = true;
        scroll_factor = 0.4;     # Scroll tezligi (kattaroq qilsangiz tezlashadi)
      };

      sensitivity = 0; 
    };

    # --- TUGMALAR (KEYBINDINGS) ---
    bind = [
      # --- DASTURLAR ---
      "$mod, Return, exec, kitty"              # Terminal
    ];
    
    # Sichqoncha bilan oynani surish
    bindm = [
      "$mod, mouse:272, movewindow"
      "$mod, mouse:273, resizewindow"
    ];
  };
}
