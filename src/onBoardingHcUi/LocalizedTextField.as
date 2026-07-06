package onBoardingHcUi
{
   import com.sulake.core.localization.ILocalizable;
   import com.sulake.core.localization._SafeCls_84;
   import flash.text.TextField;
   
   public class LocalizedTextField extends TextField implements ILocalizable
   {
      
      private static var _localizationManager:_SafeCls_84;
      
      protected var _localized:Boolean = false;
      
      private var _key:String;
      
      public function LocalizedTextField()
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
         removeOldLocalization(_key);
      }
      
      override public function set htmlText(param1:String) : void
      {
         super.htmlText = param1;
         checkLocalization(param1);
         if(_localized)
         {
         }
      }
      
      public function set localization(param1:String) : void
      {
         super.htmlText = param1;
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
            removeOldLocalization(_key);
            _key = param1;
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
