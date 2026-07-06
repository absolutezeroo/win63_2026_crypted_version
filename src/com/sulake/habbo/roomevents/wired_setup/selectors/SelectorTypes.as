package com.sulake.habbo.roomevents.wired_setup.selectors
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents.SelectorDefinition;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2661;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2869;
   
   public class SelectorTypes implements _SafeCls_2661
   {
      
      private var _types:Array = [];
      
      public function SelectorTypes()
      {
         super();
         this._types.push(new _SafeCls_4055());
         this._types.push(new _SafeCls_4318());
         this._types.push(new _SafeCls_4427());
         this._types.push(new _SafeCls_4216());
         this._types.push(new _SafeCls_4116());
         this._types.push(new _SafeCls_4075());
         this._types.push(new _SafeCls_4450());
         this._types.push(new FurniInArea());
         this._types.push(new _SafeCls_4267());
         this._types.push(new _SafeCls_4286());
         this._types.push(new _SafeCls_4373());
         this._types.push(new UsersByName());
         this._types.push(new _SafeCls_4420());
         this._types.push(new UsersInArea());
         this._types.push(new _SafeCls_4047());
         this._types.push(new UsersInGroup());
         this._types.push(new FurniWithAltitude());
         this._types.push(new _SafeCls_4353());
         this._types.push(new _SafeCls_4378());
         this._types.push(new _SafeCls_4251());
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
         return "selector";
      }
      
      public function acceptTriggerable(param1:_SafeCls_2448) : Boolean
      {
         return param1 as SelectorDefinition != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_2661 = "_-P22"
 * @identifier _SafeCls_2869 = "_-tV"
 * @identifier _SafeCls_4047 = "_-J11"
 * @identifier _SafeCls_4055 = "_-Oz"
 * @identifier _SafeCls_4075 = "_-N2i"
 * @identifier _SafeCls_4116 = "_-qB"
 * @identifier _SafeCls_4216 = "_-z1c"
 * @identifier _SafeCls_4251 = "_-F2g"
 * @identifier _SafeCls_4267 = "_-52p"
 * @identifier _SafeCls_4286 = "_-B1q"
 * @identifier _SafeCls_4318 = "_-cM"
 * @identifier _SafeCls_4353 = "_-N2W"
 * @identifier _SafeCls_4373 = "_-BS"
 * @identifier _SafeCls_4378 = "_-rE"
 * @identifier _SafeCls_4420 = "_-XR"
 * @identifier _SafeCls_4427 = "_-S2I"
 * @identifier _SafeCls_4450 = "_-K1o"
 */
