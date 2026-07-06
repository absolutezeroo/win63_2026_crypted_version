package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.PlaceholderNameSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.PlaceholderTypeSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4442 extends DefaultAddonType
   {
      
      private var _SafeStr_6038:PlaceholderNameSection;
      
      private var _SafeStr_5820:PlaceholderTypeSection;
      
      public function _SafeCls_4442()
      {
         super();
      }
      
      override public function get code() : int
      {
         return AddonCodes.FURNI_NAME_PLACEHOLDER;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_6038 = param1.createPlaceholderNameSection(l("texts.placeholder_name"),"$");
         _SafeStr_5820 = param1.createPlaceholderTypeSection("furni");
         param3.addElements(_SafeStr_6038,_SafeStr_5820);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc2_:Array = param1.stringParam.split("\t");
         var _loc5_:Boolean = param1.getBoolean(0);
         var _loc4_:String = _loc2_[0];
         var _loc3_:String = _loc2_.length > 1 ? _loc2_[1] : "";
         _SafeStr_6038.placeholderName = _loc4_;
         _SafeStr_5820.isShowMultiple = _loc5_;
         _SafeStr_5820.delimiter = _loc3_;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_5820.isShowMultiple ? 1 : 0];
      }
      
      override public function readStringParamFromForm() : String
      {
         if(!_SafeStr_5820.isShowMultiple)
         {
            return _SafeStr_6038.placeholderName;
         }
         return _SafeStr_6038.placeholderName + "\t" + _SafeStr_5820.delimiter;
      }
      
      override public function get forceHidePickFurniInstructions() : Boolean
      {
         return true;
      }
      
      override public function advancedAlwaysVisible() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4442 = "_-X1Z"
 * @identifier _SafeStr_5820 = "_-go"
 * @identifier _SafeStr_6038 = "_-fa"
 */
