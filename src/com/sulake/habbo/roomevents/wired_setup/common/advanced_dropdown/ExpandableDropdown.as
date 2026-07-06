package com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class ExpandableDropdown implements _SafeCls_47
   {
      
      private var _disposed:Boolean;
      
      private var _dropdown:_SafeCls_2308;
      
      private var _onChangeCallback:Function;
      
      private var _SafeStr_5982:Boolean = false;
      
      private var _SafeStr_6785:Boolean = false;
      
      private var _SafeStr_6076:Number = 0;
      
      private var _SafeStr_5343:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
      
      private var _SafeStr_7650:String;
      
      private var _SafeStr_5466:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
      
      public function ExpandableDropdown(param1:_SafeCls_2308, param2:String, param3:Function = null)
      {
         super();
         _dropdown = param1;
         _SafeStr_7650 = param2;
         _onChangeCallback = param3;
         _dropdown.addEventListener("WE_SELECTED",onSelectAction);
         _dropdown.addEventListener("WE_COLLAPSE",onDropdownCollapse);
      }
      
      public function init(param1:Vector.<ExpandableDropdownOption>, param2:int) : void
      {
         _SafeStr_5343 = param1;
         _SafeStr_6785 = false;
         _SafeStr_5982 = false;
         _SafeStr_6076 = 0;
         populate(param2);
      }
      
      public function get dropdownOptions() : Vector.<ExpandableDropdownOption>
      {
         return _SafeStr_5466;
      }
      
      private function populate(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:int = -1;
         _SafeStr_5466.splice(0,_SafeStr_5466.length);
         var _loc4_:Vector.<String> = new Vector.<String>();
         for each(var _loc5_ in _SafeStr_5343)
         {
            if(param1 == _loc5_.id)
            {
               _loc3_ = int(_SafeStr_5466.length);
               if(_loc5_.isAdvanced && !param2)
               {
                  _SafeStr_5982 = true;
                  populate(param1,true);
                  return;
               }
            }
            if(!_loc5_.isAdvanced || param2)
            {
               _SafeStr_5466.push(_loc5_);
               _loc4_.push(_loc5_.displayString);
            }
         }
         if(advancedOptionsAvailable && !param2)
         {
            _loc4_.push(_SafeStr_7650);
         }
         _SafeStr_6785 = true;
         _dropdown.populateWithVector(_loc4_);
         if(_loc3_ != -1)
         {
            _dropdown.selection = _loc3_;
            _SafeStr_6076 = param1;
         }
         else
         {
            _SafeStr_6076 = -1;
         }
      }
      
      private function get advancedOptionsAvailable() : Boolean
      {
         for each(var _loc1_ in _SafeStr_5343)
         {
            if(_loc1_.isAdvanced)
            {
               return true;
            }
         }
         return false;
      }
      
      private function onSelectAction(param1:_SafeCls_1884) : void
      {
         if(_dropdown.selection >= _SafeStr_5466.length)
         {
            _SafeStr_5982 = true;
            populate(_SafeStr_6076,true);
            _dropdown.openMenu();
            return;
         }
         _SafeStr_6076 = selectedOptionId;
         if(_onChangeCallback != null)
         {
            _onChangeCallback(selectedOption);
         }
      }
      
      private function onDropdownCollapse(param1:_SafeCls_1884) : void
      {
         if(_SafeStr_6785)
         {
            _SafeStr_6785 = false;
            return;
         }
         if(_SafeStr_5982 && (selectedOption == null || !selectedOption.isAdvanced))
         {
            _SafeStr_5982 = false;
            populate(selectedOptionId,false);
         }
      }
      
      public function get selectedOption() : ExpandableDropdownOption
      {
         var _loc1_:Number = _dropdown.selection;
         if(_loc1_ < 0 || _loc1_ >= _SafeStr_5466.length)
         {
            return null;
         }
         return _SafeStr_5466[_loc1_];
      }
      
      public function get selectedOptionId() : Number
      {
         return selectedOption?.id;
      }
      
      public function set selectedOptionId(param1:Number) : void
      {
         init(_SafeStr_5343,param1);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _dropdown.dispose();
         _dropdown = null;
         _onChangeCallback = null;
         _SafeStr_5343 = null;
         _SafeStr_7650 = null;
         _SafeStr_5466 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeStr_5343 = "_-G2S"
 * @identifier _SafeStr_5466 = "_-j1H"
 * @identifier _SafeStr_5982 = "_-P1A"
 * @identifier _SafeStr_6076 = "_-O2n"
 * @identifier _SafeStr_6785 = "_-v16"
 * @identifier _SafeStr_7650 = "_-J1w"
 */
