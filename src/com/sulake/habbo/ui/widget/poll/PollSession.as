package com.sulake.habbo.ui.widget.poll
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   
   public class PollSession implements _SafeCls_47
   {
      
      private var _SafeStr_4872:int = -1;
      
      private var _SafeStr_6860:PollWidget;
      
      private var _SafeStr_5369:_SafeCls_4235;
      
      private var _SafeStr_5450:_SafeCls_4235;
      
      private var _endMessage:String = "";
      
      private var _disposed:Boolean = false;
      
      public function PollSession(param1:int, param2:PollWidget)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_6860 = param2;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_5369 != null)
         {
            _SafeStr_5369.dispose();
            _SafeStr_5369 = null;
         }
         if(_SafeStr_5450 != null)
         {
            _SafeStr_5450.dispose();
            _SafeStr_5450 = null;
         }
         _SafeStr_6860 = null;
         _disposed = true;
      }
      
      public function showOffer(param1:String, param2:String) : void
      {
         hideOffer();
         _SafeStr_5369 = new PollOfferDialog(_SafeStr_4872,param1,param2,_SafeStr_6860);
         _SafeStr_5369.start();
      }
      
      public function hideOffer() : void
      {
         if(_SafeStr_5369 is PollOfferDialog)
         {
            if(!_SafeStr_5369.disposed)
            {
               _SafeStr_5369.dispose();
            }
            _SafeStr_5369 = null;
         }
      }
      
      public function showContent(param1:String, param2:String, param3:Array, param4:Boolean) : void
      {
         hideOffer();
         hideContent();
         _endMessage = param2;
         _SafeStr_5450 = new PollContentDialog(_SafeStr_4872,param1,param3,_SafeStr_6860,param4);
         _SafeStr_5450.start();
      }
      
      public function hideContent() : void
      {
         if(_SafeStr_5450 is PollContentDialog)
         {
            if(!_SafeStr_5450.disposed)
            {
               _SafeStr_5450.dispose();
            }
            _SafeStr_5450 = null;
         }
      }
      
      public function showThanks() : void
      {
         _SafeStr_6860.windowManager.alert("${poll_thanks_title}",_endMessage,0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
         {
            param1.dispose();
         });
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_4235 = "_-41d"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5369 = "_-F2s"
 * @identifier _SafeStr_5450 = "_-g1J"
 * @identifier _SafeStr_6860 = "_-Q2p"
 */
