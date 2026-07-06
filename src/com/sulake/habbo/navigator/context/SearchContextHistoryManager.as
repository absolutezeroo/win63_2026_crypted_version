package com.sulake.habbo.navigator.context
{
   import com.sulake.habbo.navigator.HabboNewNavigator;
   
   public class SearchContextHistoryManager
   {
      
      private var _SafeStr_5232:Vector.<SearchContext> = new Vector.<SearchContext>(0);
      
      private var _SafeStr_5042:int = -1;
      
      public function SearchContextHistoryManager(param1:HabboNewNavigator)
      {
         super();
      }
      
      public function addSearchContextAtCurrentOffset(param1:SearchContext) : int
      {
         if(_SafeStr_5232.length > _SafeStr_5042 + 1)
         {
            _SafeStr_5232.splice(_SafeStr_5042 + 1,_SafeStr_5232.length - _SafeStr_5042);
         }
         _SafeStr_5232.push(param1);
         return ++_SafeStr_5042;
      }
      
      public function getPreviousSearchContextAndGoBack() : SearchContext
      {
         if(hasPrevious)
         {
            return _SafeStr_5232[--_SafeStr_5042];
         }
         return null;
      }
      
      public function getNextSearchContextAndMoveForward() : SearchContext
      {
         if(hasNext)
         {
            return _SafeStr_5232[++_SafeStr_5042];
         }
         return null;
      }
      
      public function get hasNext() : Boolean
      {
         return _SafeStr_5042 + 1 < _SafeStr_5232.length;
      }
      
      public function get hasPrevious() : Boolean
      {
         return _SafeStr_5042 > 0 && _SafeStr_5232.length > 0;
      }
      
      public function toString() : String
      {
         var _loc1_:int = 0;
         var _loc2_:String = "history: [";
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_5232.length)
         {
            _loc2_ += _SafeStr_5232[_loc1_].toString();
            if(_loc1_ < _SafeStr_5232.length - 1)
            {
               _loc2_ = _loc2_ += ",";
            }
            _loc1_++;
         }
         return _loc2_ + "] browsing offset: " + _SafeStr_5042;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5042 = "_-TK"
 * @identifier _SafeStr_5232 = "_-l1v"
 */
