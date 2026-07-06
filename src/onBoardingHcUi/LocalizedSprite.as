package onBoardingHcUi
{
   import com.sulake.core.localization.ILocalizable;
   import com.sulake.core.localization._SafeCls_84;
   import flash.display.Sprite;
   
   public class LocalizedSprite extends Sprite implements ILocalizable
   {
      
      private static var _localizationManager:_SafeCls_84;
      
      protected var _localized:Boolean = false;
      
      public function LocalizedSprite()
      {
         super();
      }
      
      public static function set localizationManager(param1:_SafeCls_84) : void
      {
         _localizationManager = param1;
      }
      
      public static function get localizationManager() : _SafeCls_84
      {
         return _localizationManager;
      }
      
      public function dispose() : void
      {
         var _loc1_:String = "";
         if(this is Button)
         {
            _loc1_ = (this as Button).label;
         }
         removeOldLocalization(_loc1_);
      }
      
      public function set localization(param1:String) : void
      {
         if(this is Button)
         {
            (this as Button).localizedText = param1;
         }
      }
      
      protected function removeOldLocalization(param1:String) : void
      {
         if(_localized)
         {
            localizationManager.removeListener(param1.slice(2,param1.indexOf("}")),this);
            _localized = false;
         }
      }
      
      protected function checkLocalization(param1:String) : void
      {
         if(localizationManager && param1 && param1.charAt(0) == "$" && param1.charAt(1) == "{")
         {
            _localized = true;
            localizationManager.registerListener(param1.slice(2,param1.indexOf("}")),this);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_84 = "_-F0"
 */
