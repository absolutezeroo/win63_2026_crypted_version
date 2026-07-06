package com.sulake.habbo.roomevents.wired_setup.variables
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3390;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2661;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2869;
   
   public class VariableTypes implements _SafeCls_2661
   {
      
      private var _types:Array = [];
      
      public function VariableTypes()
      {
         super();
         _types.push(new _SafeCls_4145());
         _types.push(new _SafeCls_4367());
         _types.push(new _SafeCls_4098());
         _types.push(new _SafeCls_4417());
         _types.push(new ReferenceVariable());
         _types.push(new _SafeCls_4245());
         _types.push(new _SafeCls_4328());
         _types.push(new _SafeCls_4356());
         _types.push(new _SafeCls_4184());
      }
      
      public function getElementByCode(param1:int) : _SafeCls_2869
      {
         for each(var _loc2_ in _types)
         {
            if(_loc2_.code == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getKey() : String
      {
         return "variable";
      }
      
      public function acceptTriggerable(param1:_SafeCls_2448) : Boolean
      {
         return param1 as _SafeCls_3390 != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_2661 = "_-P22"
 * @identifier _SafeCls_2869 = "_-tV"
 * @identifier _SafeCls_3390 = "_-l1i"
 * @identifier _SafeCls_4098 = "_-5q"
 * @identifier _SafeCls_4145 = "_-f1k"
 * @identifier _SafeCls_4184 = "_-515"
 * @identifier _SafeCls_4245 = "_-81l"
 * @identifier _SafeCls_4328 = "_-72M"
 * @identifier _SafeCls_4356 = "_-O2O"
 * @identifier _SafeCls_4367 = "_-r1U"
 * @identifier _SafeCls_4417 = "_-mS"
 */
