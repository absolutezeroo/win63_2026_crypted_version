package com.sulake.habbo.room.utils
{
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2223
   {
      
      private var _SafeStr_6722:int = 0;
      
      private var _SafeStr_5383:_SafeCls_1751 = null;
      
      private var _legacyGeometry:_SafeCls_1855 = null;
      
      private var _SafeStr_5934:_SafeCls_2224 = null;
      
      private var _SafeStr_6790:_SafeCls_1907 = null;
      
      private var _selectedObject:_SafeCls_1738 = null;
      
      private var _placedObject:_SafeCls_1738 = null;
      
      private var _SafeStr_9155:String = null;
      
      private var _SafeStr_5504:_SafeCls_481 = new _SafeCls_481();
      
      private var _SafeStr_5485:_SafeCls_481 = new _SafeCls_481();
      
      private var _mouseButtonCursorOwners:Array = [];
      
      public function _SafeCls_2223(param1:int)
      {
         super();
         _SafeStr_6722 = param1;
         _legacyGeometry = new _SafeCls_1855();
         _SafeStr_6790 = new _SafeCls_1907();
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get furniStackingHeightMap() : _SafeCls_1751
      {
         return _SafeStr_5383;
      }
      
      public function set furniStackingHeightMap(param1:_SafeCls_1751) : void
      {
         if(_SafeStr_5383 != null)
         {
            _SafeStr_5383.dispose();
         }
         _SafeStr_5383 = param1;
         if(_SafeStr_5934)
         {
            _SafeStr_5934.dispose();
         }
         if(_SafeStr_5383)
         {
            _SafeStr_5934 = new _SafeCls_2224(_SafeStr_5383.width,_SafeStr_5383.height);
         }
      }
      
      public function get legacyGeometry() : _SafeCls_1855
      {
         return _legacyGeometry;
      }
      
      public function get tileObjectMap() : _SafeCls_2224
      {
         return _SafeStr_5934;
      }
      
      public function get roomCamera() : _SafeCls_1907
      {
         return _SafeStr_6790;
      }
      
      public function get worldType() : String
      {
         return _SafeStr_9155;
      }
      
      public function set worldType(param1:String) : void
      {
         _SafeStr_9155 = param1;
      }
      
      public function get selectedObject() : _SafeCls_1738
      {
         return _selectedObject;
      }
      
      public function set selectedObject(param1:_SafeCls_1738) : void
      {
         if(_selectedObject != null)
         {
            _selectedObject.dispose();
         }
         _selectedObject = param1;
      }
      
      public function get placedObject() : _SafeCls_1738
      {
         return _placedObject;
      }
      
      public function set placedObject(param1:_SafeCls_1738) : void
      {
         if(_placedObject != null)
         {
            _placedObject.dispose();
         }
         _placedObject = param1;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5383 != null)
         {
            _SafeStr_5383.dispose();
            _SafeStr_5383 = null;
         }
         if(_legacyGeometry != null)
         {
            _legacyGeometry.dispose();
            _legacyGeometry = null;
         }
         if(_SafeStr_6790 != null)
         {
            _SafeStr_6790.dispose();
            _SafeStr_6790 = null;
         }
         if(_selectedObject != null)
         {
            _selectedObject.dispose();
            _selectedObject = null;
         }
         if(_placedObject != null)
         {
            _placedObject.dispose();
            _placedObject = null;
         }
         if(_SafeStr_5504 != null)
         {
            _SafeStr_5504.dispose();
            _SafeStr_5504 = null;
         }
         if(_SafeStr_5485 != null)
         {
            _SafeStr_5485.dispose();
            _SafeStr_5485 = null;
         }
         if(_SafeStr_5934 != null)
         {
            _SafeStr_5934.dispose();
            _SafeStr_5934 = null;
         }
      }
      
      public function addFurnitureData(param1:_SafeCls_2114) : void
      {
         if(param1 != null)
         {
            _SafeStr_5504.remove(param1.id);
            _SafeStr_5504.add(param1.id,param1);
         }
      }
      
      public function getFurnitureData() : _SafeCls_2114
      {
         if(_SafeStr_5504.length > 0)
         {
            return getFurnitureDataWithId(_SafeStr_5504.getKey(0));
         }
         return null;
      }
      
      public function getFurnitureDataWithId(param1:int) : _SafeCls_2114
      {
         return _SafeStr_5504.remove(param1);
      }
      
      public function addWallItemData(param1:_SafeCls_2114) : void
      {
         if(param1 != null)
         {
            _SafeStr_5485.remove(param1.id);
            _SafeStr_5485.add(param1.id,param1);
         }
      }
      
      public function getWallItemData() : _SafeCls_2114
      {
         if(_SafeStr_5485.length > 0)
         {
            return getWallItemDataWithId(_SafeStr_5485.getKey(0));
         }
         return null;
      }
      
      public function getWallItemDataWithId(param1:int) : _SafeCls_2114
      {
         return _SafeStr_5485.remove(param1);
      }
      
      public function addButtonMouseCursorOwner(param1:String) : Boolean
      {
         var _loc2_:int = _mouseButtonCursorOwners.indexOf(param1);
         if(_loc2_ == -1)
         {
            _mouseButtonCursorOwners.push(param1);
            return true;
         }
         return false;
      }
      
      public function removeButtonMouseCursorOwner(param1:String) : Boolean
      {
         var _loc2_:int = _mouseButtonCursorOwners.indexOf(param1);
         if(_loc2_ > -1)
         {
            _mouseButtonCursorOwners.splice(_loc2_,1);
            return true;
         }
         return false;
      }
      
      public function hasButtonMouseCursorOwners() : Boolean
      {
         return _mouseButtonCursorOwners.length > 0;
      }
      
      public function get mouseButtonCursorOwners() : Array
      {
         return _mouseButtonCursorOwners;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1738 = "_-U2D"
 * @identifier _SafeCls_1751 = "_-921"
 * @identifier _SafeCls_1855 = "_-IH"
 * @identifier _SafeCls_1907 = "_-B22"
 * @identifier _SafeCls_2114 = "_-y1a"
 * @identifier _SafeCls_2223 = "_-X2C"
 * @identifier _SafeCls_2224 = "_-S2u"
 * @identifier _SafeStr_5383 = "_-72R"
 * @identifier _SafeStr_5485 = "_-j1e"
 * @identifier _SafeStr_5504 = "_-e1E"
 * @identifier _SafeStr_5934 = "_-51i"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_6790 = "_-42j"
 * @identifier _SafeStr_9155 = "_-B1I"
 */
