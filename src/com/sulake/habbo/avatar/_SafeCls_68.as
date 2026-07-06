package com.sulake.habbo.avatar
{
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2110;
   import flash.events.IEventDispatcher;
   
   public interface _SafeCls_68 extends IUnknown
   {
      
      function openEditor(param1:uint, param2:_SafeCls_2054, param3:Array = null, param4:Boolean = false, param5:String = null, param6:String = "generic") : _SafeCls_2110;
      
      function embedEditorToContext(param1:uint, param2:_SafeCls_1828, param3:_SafeCls_2054 = null, param4:Array = null, param5:Boolean = false, param6:Boolean = false) : Boolean;
      
      function loadAvatarInEditor(param1:uint, param2:String, param3:String, param4:int = 0) : void;
      
      function loadOwnAvatarInEditor(param1:uint) : void;
      
      function get events() : IEventDispatcher;
      
      function close(param1:uint) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_68 = "_-AR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2054 = "_-ay"
 * @identifier _SafeCls_2110 = "_-B25"
 */
