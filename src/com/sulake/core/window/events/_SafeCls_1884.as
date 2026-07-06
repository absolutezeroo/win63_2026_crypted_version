package com.sulake.core.window.events
{
   import com.sulake.core.window._SafeCls_1728;
   
   public class _SafeCls_1884
   {
      
      public static const _SafeStr_11034:String = "WE_DESTROY";
      
      public static const _SafeStr_11249:String = "WE_DESTROYED";
      
      public static const _SafeStr_11288:String = "WE_OPEN";
      
      public static const _SafeStr_11126:String = "WE_OPENED";
      
      public static const _SafeStr_11745:String = "WE_CLOSE";
      
      public static const _SafeStr_11444:String = "WE_CLOSED";
      
      public static const WINDOW_EVENT_FOCUS:String = "WE_FOCUS";
      
      public static const _SafeStr_10999:String = "WE_FOCUSED";
      
      public static const WINDOW_EVENT_UNFOCUS:String = "WE_UNFOCUS";
      
      public static const _SafeStr_11517:String = "WE_UNFOCUSED";
      
      public static const _SafeStr_10914:String = "WE_ACTIVATE";
      
      public static const _SafeStr_11140:String = "WE_ACTIVATED";
      
      public static const _SafeStr_11100:String = "WE_DEACTIVATE";
      
      public static const _SafeStr_10748:String = "WE_DEACTIVATED";
      
      public static const _SafeStr_10781:String = "WE_SELECT";
      
      public static const _SafeStr_10513:String = "WE_SELECTED";
      
      public static const _SafeStr_11107:String = "WE_UNSELECT";
      
      public static const _SafeStr_11524:String = "WE_UNSELECTED";
      
      public static const WINDOW_EVENT_LOCK:String = "WE_LOCK";
      
      public static const _SafeStr_10984:String = "WE_LOCKED";
      
      public static const WINDOW_EVENT_UNLOCK:String = "WE_UNLOCK";
      
      public static const _SafeStr_11237:String = "WE_UNLOCKED";
      
      public static const _SafeStr_10570:String = "WE_ENABLE";
      
      public static const _SafeStr_11651:String = "WE_ENABLED";
      
      public static const _SafeStr_10478:String = "WE_DISABLE";
      
      public static const _SafeStr_11366:String = "WE_DISABLED";
      
      public static const _SafeStr_11179:String = "WE_RELOCATE";
      
      public static const _SafeStr_10763:String = "WE_RELOCATED";
      
      public static const _SafeStr_11530:String = "WE_RESIZE";
      
      public static const _SafeStr_11614:String = "WE_RESIZED";
      
      public static const _SafeStr_11632:String = "WE_MINIMIZE";
      
      public static const _SafeStr_10957:String = "WE_MINIMIZED";
      
      public static const _SafeStr_10541:String = "WE_MAXIMIZE";
      
      public static const _SafeStr_10902:String = "WE_MAXIMIZED";
      
      public static const WINDOW_EVENT_RESTORE:String = "WE_RESTORE";
      
      public static const _SafeStr_11071:String = "WE_RESTORED";
      
      public static const _SafeStr_11519:String = "WE_EXPANDED";
      
      public static const _SafeStr_11145:String = "WE_COLLAPSE";
      
      public static const _SafeStr_11322:String = "WE_CHILD_ADDED";
      
      public static const _SafeStr_11655:String = "WE_CHILD_REMOVED";
      
      public static const _SafeStr_11574:String = "WE_CHILD_RELOCATED";
      
      public static const _SafeStr_11240:String = "WE_CHILD_RESIZED";
      
      public static const _SafeStr_10486:String = "WE_CHILD_ACTIVATED";
      
      public static const _SafeStr_10735:String = "WE_CHILD_VISIBILITY";
      
      public static const _SafeStr_10821:String = "WE_PARENT_ADDED";
      
      public static const _SafeStr_11344:String = "WE_PARENT_REMOVED";
      
      public static const _SafeStr_11335:String = "WE_PARENT_RELOCATED";
      
      public static const _SafeStr_10705:String = "WE_PARENT_RESIZED";
      
      public static const _SafeStr_11153:String = "WE_PARENT_ACTIVATED";
      
      public static const _SafeStr_11601:String = "WE_OK";
      
      public static const _SafeStr_10497:String = "WE_CANCEL";
      
      public static const WINDOW_EVENT_CHANGE:String = "WE_CHANGE";
      
      public static const _SafeStr_10585:String = "WE_SCROLL";
      
      public static const UNKNOWN:String = "";
      
      private static const _SafeStr_7347:Array = [];
      
      protected var _SafeStr_4778:String;
      
      protected var _window:_SafeCls_1728;
      
      protected var _SafeStr_5891:_SafeCls_1728;
      
      protected var _SafeStr_5704:Boolean;
      
      protected var _SafeStr_5651:Boolean;
      
      protected var _SafeStr_4656:Boolean;
      
      protected var _SafeStr_6426:Array;
      
      public function _SafeCls_1884()
      {
         super();
      }
      
      public static function allocate(param1:String, param2:_SafeCls_1728, param3:_SafeCls_1728, param4:Boolean = false) : _SafeCls_1884
      {
         var _loc5_:_SafeCls_1884 = _SafeStr_7347.length > 0 ? _SafeStr_7347.pop() : new _SafeCls_1884();
         _loc5_._SafeStr_4778 = param1;
         _loc5_._window = param2;
         _loc5_._SafeStr_5891 = param3;
         _loc5_._SafeStr_5651 = param4;
         _loc5_._SafeStr_4656 = false;
         _loc5_._SafeStr_6426 = _SafeStr_7347;
         return _loc5_;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get target() : _SafeCls_1728
      {
         return _window;
      }
      
      public function get window() : _SafeCls_1728
      {
         return _window;
      }
      
      public function get related() : _SafeCls_1728
      {
         return _SafeStr_5891;
      }
      
      public function get cancelable() : Boolean
      {
         return _SafeStr_5651;
      }
      
      public function recycle() : void
      {
         if(_SafeStr_4656)
         {
            throw new Error("Event already recycled!");
         }
         _window = _SafeStr_5891 = null;
         _SafeStr_4656 = true;
         _SafeStr_5704 = false;
         _SafeStr_6426.push(this);
      }
      
      public function clone() : _SafeCls_1884
      {
         return allocate(_SafeStr_4778,window,related,cancelable);
      }
      
      public function preventDefault() : void
      {
         preventWindowOperation();
      }
      
      public function isDefaultPrevented() : Boolean
      {
         return _SafeStr_5704;
      }
      
      public function preventWindowOperation() : void
      {
         if(cancelable)
         {
            _SafeStr_5704 = true;
            return;
         }
         throw new Error("Attempted to prevent window operation that is not cancelable!");
      }
      
      public function isWindowOperationPrevented() : Boolean
      {
         return _SafeStr_5704;
      }
      
      public function stopPropagation() : void
      {
         _SafeStr_5704 = true;
      }
      
      public function stopImmediatePropagation() : void
      {
         _SafeStr_5704 = true;
      }
      
      public function toString() : String
      {
         return "WindowEvent { type: " + _SafeStr_4778 + " cancelable: " + _SafeStr_5651 + " window: " + _window + " }";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4656 = "_-q6"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_5651 = "_-J1E"
 * @identifier _SafeStr_5704 = "_-m1V"
 * @identifier _SafeStr_5891 = "_-U1i"
 * @identifier _SafeStr_6426 = "_-sq"
 * @identifier _SafeStr_7347 = "_-c1s"
 * @identifier _SafeStr_10478 = "_-u1j"
 * @identifier _SafeStr_10486 = "_-S1k"
 * @identifier _SafeStr_10497 = "_-D25"
 * @identifier _SafeStr_10513 = "_-k1d"
 * @identifier _SafeStr_10541 = "_-Tp"
 * @identifier _SafeStr_10570 = "_-q15"
 * @identifier _SafeStr_10585 = "_-pE"
 * @identifier _SafeStr_10705 = "_-NG"
 * @identifier _SafeStr_10735 = "_-p1Y"
 * @identifier _SafeStr_10748 = "_-l1C"
 * @identifier _SafeStr_10763 = "_-F1u"
 * @identifier _SafeStr_10781 = "_-Z9"
 * @identifier _SafeStr_10821 = "_-U18"
 * @identifier _SafeStr_10902 = "_-JX"
 * @identifier _SafeStr_10914 = "_-i1E"
 * @identifier _SafeStr_10957 = "_-02b"
 * @identifier _SafeStr_10984 = "_-R1m"
 * @identifier _SafeStr_10999 = "_-T1g"
 * @identifier _SafeStr_11034 = "_-424"
 * @identifier _SafeStr_11071 = "_-W1z"
 * @identifier _SafeStr_11100 = "_-78"
 * @identifier _SafeStr_11107 = "_-R1q"
 * @identifier _SafeStr_11126 = "_-d0"
 * @identifier _SafeStr_11140 = "_-a1q"
 * @identifier _SafeStr_11145 = "_-Tu"
 * @identifier _SafeStr_11153 = "_-k19"
 * @identifier _SafeStr_11179 = "_-018"
 * @identifier _SafeStr_11237 = "_-61B"
 * @identifier _SafeStr_11240 = "_-01l"
 * @identifier _SafeStr_11249 = "_-MU"
 * @identifier _SafeStr_11288 = "_-lT"
 * @identifier _SafeStr_11322 = "_-D1L"
 * @identifier _SafeStr_11335 = "_-F5"
 * @identifier _SafeStr_11344 = "_-PA"
 * @identifier _SafeStr_11366 = "_-mq"
 * @identifier _SafeStr_11444 = "_-w1d"
 * @identifier _SafeStr_11517 = "_-r1s"
 * @identifier _SafeStr_11519 = "_-F1n"
 * @identifier _SafeStr_11524 = "_-aA"
 * @identifier _SafeStr_11530 = "_-rS"
 * @identifier _SafeStr_11574 = "_-Z2b"
 * @identifier _SafeStr_11601 = "_-a2a"
 * @identifier _SafeStr_11614 = "_-w1J"
 * @identifier _SafeStr_11632 = "_-pj"
 * @identifier _SafeStr_11651 = "_-PF"
 * @identifier _SafeStr_11655 = "_-O1h"
 * @identifier _SafeStr_11745 = "_-UU"
 */
