package login
{
   import com.sulake.habbo.communication.login._SafeCls_82;
   import com.sulake.habbo.communication.login._SafeCls_79;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.LocationChangeEvent;
   import flash.geom.Rectangle;
   import flash.media.StageWebView;
   
   public class WebCaptchaView extends Sprite implements _SafeCls_79
   {
      
      private static var _SafeStr_5874:StageWebView;
      
      private static const CAPTCHA_ENDPOINT:String = "/api/public/captcha";
      
      private static const TOKEN_KEY:String = "token=";
      
      private var _SafeStr_4593:_SafeCls_82;
      
      public function WebCaptchaView(param1:_SafeCls_82)
      {
         super();
         _SafeStr_4593 = param1;
         addEventListener("addedToStage",onAddedToStage);
      }
      
      private static function resolveToken(param1:String) : String
      {
         var _loc2_:int = int(param1 != null ? param1.indexOf("token=") : -1);
         if(_loc2_ < 0)
         {
            return null;
         }
         return param1.substr(_loc2_ + "token=".length);
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         var _loc2_:String = _SafeStr_4593.getProperty("web.api") + "/api/public/captcha";
         _SafeCls_51.log("[WebCaptchaView] Initialize url: " + _loc2_);
         this.width = stage.stageWidth;
         this.height = stage.stageHeight;
         if(_SafeStr_5874 == null)
         {
            _SafeStr_5874 = new StageWebView(true);
            _SafeStr_5874.stage = this.stage;
            _SafeStr_5874.viewPort = new Rectangle(0,100,stage.width,stage.height - 100);
            _SafeStr_5874.loadURL(_loc2_);
            _SafeStr_5874.addEventListener("locationChange",onLocationChange);
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_4593 = null;
         if(_SafeStr_5874)
         {
            _SafeStr_5874.removeEventListener("locationChange",onLocationChange);
            _SafeStr_5874.dispose();
         }
      }
      
      private function onLocationChange(param1:LocationChangeEvent) : void
      {
         var _loc2_:String = resolveToken(param1.location);
         if(_loc2_ != null)
         {
            _SafeStr_4593.handleCaptchaResult(_loc2_);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_79 = "_-I2w"
 * @identifier _SafeCls_82 = "_-G2e"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_5874 = "_-M16"
 */
