package onBoardingHcUi
{
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.geom.Rectangle;
   
   public class ColouredButton extends Button
   {
      
      public static const BUTTON_RED:String = "red";
      
      public static const BUTTON_GREEN:String = "gfreen";
      
      public static const BUTTON_YELLOW:String = "yellow";
      
      private static const button_green_png:Class = button_skin_green_png$7c0b6e6ca6870e0ad30d013d11a868bc938325387;
      
      private static const button_green_pressed_png:Class = button_skin_green_pressed_png$0ff4ef4f533968ea26a1685fe62607b3244852253;
      
      private static const button_green_inactive_png:Class = _SafeCls_2192;
      
      private static const button_green_rollover_png:Class = _SafeCls_2193;
      
      private static const button_red_png:Class = _SafeCls_2195;
      
      private static const button_red_pressed_png:Class = _SafeCls_2196;
      
      private static const button_red_rollover_png:Class = _SafeCls_2197;
      
      private static const button_red_inactive_png:Class = _SafeCls_2194;
      
      private static const button_yellow_png:Class = _SafeCls_2199;
      
      private static const button_yellow_pressed_png:Class = button_skin_yellow_pressed_png$0c32ab6686ac0ec39a5f93f898a68c2e1232294318;
      
      private static const button_yellow_rollover_png:Class = _SafeCls_2200;
      
      private static const button_yellow_inactive_png:Class = _SafeCls_2198;
      
      private static const icon_hc:Class = hc_small_png$d72fdb098bcb32d91c52a9c012bc94181337975125;
      
      private var defaultBg:DisplayObject;
      
      private var pressedBg:DisplayObject;
      
      private var inactiveBg:DisplayObject;
      
      private var rolloverBg:DisplayObject;
      
      private var _icon:Bitmap;
      
      public function ColouredButton(param1:String, param2:String, param3:Rectangle, param4:Boolean, param5:Function, param6:uint = 16777215)
      {
         switch(param1)
         {
            case "red":
               defaultBg = LoaderUI.createScale9GridShapeFromImage(Bitmap(new button_red_png()).bitmapData,new Rectangle(8,10,6,4));
               pressedBg = LoaderUI.createScale9GridShapeFromImage(Bitmap(new button_red_pressed_png()).bitmapData,new Rectangle(8,10,6,4));
               inactiveBg = LoaderUI.createScale9GridShapeFromImage(Bitmap(new button_red_inactive_png()).bitmapData,new Rectangle(8,10,6,4));
               rolloverBg = LoaderUI.createScale9GridShapeFromImage(Bitmap(new button_red_rollover_png()).bitmapData,new Rectangle(8,10,6,4));
               break;
            case "gfreen":
               defaultBg = LoaderUI.createScale9GridShapeFromImage(Bitmap(new button_green_png()).bitmapData,new Rectangle(8,10,6,4));
               pressedBg = LoaderUI.createScale9GridShapeFromImage(Bitmap(new button_green_pressed_png()).bitmapData,new Rectangle(8,10,6,4));
               inactiveBg = LoaderUI.createScale9GridShapeFromImage(Bitmap(new button_green_inactive_png()).bitmapData,new Rectangle(8,10,6,4));
               rolloverBg = LoaderUI.createScale9GridShapeFromImage(Bitmap(new button_green_rollover_png()).bitmapData,new Rectangle(8,10,6,4));
               break;
            case "yellow":
               defaultBg = LoaderUI.createScale9GridShapeFromImage(Bitmap(new button_yellow_png()).bitmapData,new Rectangle(8,10,6,4));
               pressedBg = LoaderUI.createScale9GridShapeFromImage(Bitmap(new button_yellow_pressed_png()).bitmapData,new Rectangle(8,10,6,4));
               inactiveBg = LoaderUI.createScale9GridShapeFromImage(Bitmap(new button_yellow_inactive_png()).bitmapData,new Rectangle(8,10,6,4));
               rolloverBg = LoaderUI.createScale9GridShapeFromImage(Bitmap(new button_yellow_rollover_png()).bitmapData,new Rectangle(8,10,6,4));
               _icon = Bitmap(new icon_hc());
         }
         super(param2,param3,param4,param5,param6);
      }
      
      override protected function get defaultBackground() : DisplayObject
      {
         return defaultBg;
      }
      
      override protected function get pressedBackground() : DisplayObject
      {
         return pressedBg;
      }
      
      override protected function get inactiveBackground() : DisplayObject
      {
         return inactiveBg;
      }
      
      override protected function get rolloverBackground() : DisplayObject
      {
         return rolloverBg;
      }
      
      override protected function get etching() : Boolean
      {
         return false;
      }
      
      override protected function get padding() : int
      {
         return 64;
      }
      
      override protected function get textColour() : uint
      {
         return 16777215;
      }
      
      override protected function get icon() : Bitmap
      {
         return _icon;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2192 = "button_skin_green_inactive_png$093dd94fee83e00a9cc116c11602c268-345548546"
 * @identifier _SafeCls_2193 = "button_skin_green_rollover_png$c23bebcdd514fa398e595abf70a87228-1882025132"
 * @identifier _SafeCls_2194 = "button_skin_pink_inactive_png$177738cb48c12901e35e63c41b994815-1767555789"
 * @identifier _SafeCls_2195 = "button_skin_pink_png$c84d4947e6c7b15f4cf3bb92051a4a5f-924592947"
 * @identifier _SafeCls_2196 = "button_skin_pink_pressed_png$6b1f893a9fc8aae15a3f4d3bdb0cd763-1220750424"
 * @identifier _SafeCls_2197 = "button_skin_pink_rollover_png$de024972b5bb0077f59c724a040f9a42-1156549207"
 * @identifier _SafeCls_2198 = "button_skin_yellow_inactive_png$ce662c91f42d826d88c44dc7dd8a056b-574685427"
 * @identifier _SafeCls_2199 = "button_skin_yellow_png$e08be3baa1979132c3abfded49a7d09c-1462798541"
 * @identifier _SafeCls_2200 = "button_skin_yellow_rollover_png$5098015a67d2f337a84175e5031b9261-496355349"
 */
