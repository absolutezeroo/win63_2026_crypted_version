package deng.fzip
{
   import deng.utils._SafeCls_3641;
   import flash.utils.*;
   
   public class FZipFile
   {
      
      public static const COMPRESSION_NONE:int = 0;
      
      public static const COMPRESSION_SHRUNK:int = 1;
      
      public static const COMPRESSION_REDUCED_1:int = 2;
      
      public static const COMPRESSION_REDUCED_2:int = 3;
      
      public static const COMPRESSION_REDUCED_3:int = 4;
      
      public static const COMPRESSION_REDUCED_4:int = 5;
      
      public static const COMPRESSION_IMPLODED:int = 6;
      
      public static const COMPRESSION_TOKENIZED:int = 7;
      
      public static const COMPRESSION_DEFLATED:int = 8;
      
      public static const COMPRESSION_DEFLATED_EXT:int = 9;
      
      public static const COMPRESSION_IMPLODED_PKWARE:int = 10;
      
      protected static var HAS_UNCOMPRESS:Boolean = describeType(ByteArray).factory.method.(@name == "uncompress").parameter.length() > 0;
      
      protected static var _SafeStr_7487:Boolean = describeType(ByteArray).factory.method.(@name == "inflate").length() > 0;
      
      protected var _SafeStr_7726:int = 0;
      
      protected var _versionNumber:String = "2.0";
      
      protected var _SafeStr_6312:int = 8;
      
      protected var _SafeStr_8564:Boolean = false;
      
      protected var _SafeStr_10189:int = -1;
      
      protected var _implodeShannonFanoTrees:int = -1;
      
      protected var _SafeStr_9686:int = -1;
      
      protected var _SafeStr_7992:Boolean = false;
      
      protected var _SafeStr_9945:Boolean = false;
      
      protected var _SafeStr_6343:Date;
      
      protected var _adler32:uint;
      
      protected var _hasAdler32:Boolean = false;
      
      protected var _sizeFilename:uint = 0;
      
      protected var _SafeStr_7905:uint = 0;
      
      protected var _filename:String = "";
      
      protected var _SafeStr_5381:String;
      
      protected var _SafeStr_8172:Dictionary;
      
      protected var _SafeStr_9441:String = "";
      
      protected var _content:ByteArray;
      
      internal var _crc32:uint;
      
      internal var _sizeCompressed:uint = 0;
      
      internal var _sizeUncompressed:uint = 0;
      
      protected var isCompressed:Boolean = false;
      
      protected var _SafeStr_4663:Function;
      
      public function FZipFile(param1:String = "utf-8")
      {
         _SafeStr_4663 = parseFileHead;
         super();
         _SafeStr_5381 = param1;
         _SafeStr_8172 = new Dictionary();
         _content = new ByteArray();
         _content.endian = "bigEndian";
      }
      
      public function get date() : Date
      {
         return _SafeStr_6343;
      }
      
      public function set date(param1:Date) : void
      {
         _SafeStr_6343 = param1 ?? new Date();
      }
      
      public function get filename() : String
      {
         return _filename;
      }
      
      public function set filename(param1:String) : void
      {
         _filename = param1;
      }
      
      internal function get hasDataDescriptor() : Boolean
      {
         return _SafeStr_7992;
      }
      
      public function get content() : ByteArray
      {
         if(isCompressed)
         {
            uncompress();
         }
         return _content;
      }
      
      public function set content(param1:ByteArray) : void
      {
         setContent(param1);
      }
      
      public function setContent(param1:ByteArray, param2:Boolean = true) : void
      {
         if(param1 != null && param1.length > 0)
         {
            param1.position = 0;
            param1.readBytes(_content,0,param1.length);
            _crc32 = _SafeCls_3641.CRC32(_content);
            _hasAdler32 = false;
         }
         else
         {
            _content.length = 0;
            _content.position = 0;
            isCompressed = false;
         }
         if(param2)
         {
            compress();
         }
         else
         {
            _sizeUncompressed = _sizeCompressed = _content.length;
         }
      }
      
      public function get versionNumber() : String
      {
         return _versionNumber;
      }
      
      public function get sizeCompressed() : uint
      {
         return _sizeCompressed;
      }
      
      public function get sizeUncompressed() : uint
      {
         return _sizeUncompressed;
      }
      
      public function getContentAsString(param1:Boolean = true, param2:String = "utf-8") : String
      {
         var _loc3_:String = null;
         if(isCompressed)
         {
            uncompress();
         }
         _content.position = 0;
         if(param2 == "utf-8")
         {
            _loc3_ = _content.readUTFBytes(_content.bytesAvailable);
         }
         else
         {
            _loc3_ = _content.readMultiByte(_content.bytesAvailable,param2);
         }
         _content.position = 0;
         if(param1)
         {
            compress();
         }
         return _loc3_;
      }
      
      public function setContentAsString(param1:String, param2:String = "utf-8", param3:Boolean = true) : void
      {
         _content.length = 0;
         _content.position = 0;
         isCompressed = false;
         if(param1 != null && param1.length > 0)
         {
            if(param2 == "utf-8")
            {
               _content.writeUTFBytes(param1);
            }
            else
            {
               _content.writeMultiByte(param1,param2);
            }
            _crc32 = _SafeCls_3641.CRC32(_content);
            _hasAdler32 = false;
         }
         if(param3)
         {
            compress();
         }
         else
         {
            _sizeUncompressed = _sizeCompressed = _content.length;
         }
      }
      
      public function serialize(param1:IDataOutput, param2:Boolean, param3:Boolean = false, param4:uint = 0) : uint
      {
         var _loc7_:ByteArray = null;
         var _loc14_:Boolean = false;
         if(param1 == null)
         {
            return 0;
         }
         if(param3)
         {
            param1.writeUnsignedInt(33639248);
            param1.writeShort(_SafeStr_7726 << 8 | 0x14);
         }
         else
         {
            param1.writeUnsignedInt(67324752);
         }
         param1.writeShort(_SafeStr_7726 << 8 | 0x14);
         param1.writeShort(_SafeStr_5381 == "utf-8" ? 2048 : 0);
         param1.writeShort(isCompressed ? 8 : 0);
         var _loc6_:Date = _SafeStr_6343 ?? new Date();
         var _loc11_:uint = uint(uint(_loc6_.getSeconds()) | uint(_loc6_.getMinutes()) << 5 | uint(_loc6_.getHours()) << 11);
         var _loc8_:uint = uint(uint(_loc6_.getDate()) | uint(_loc6_.getMonth() + 1) << 5 | uint(_loc6_.getFullYear() - 1980) << 9);
         param1.writeShort(_loc11_);
         param1.writeShort(_loc8_);
         param1.writeUnsignedInt(_crc32);
         param1.writeUnsignedInt(_sizeCompressed);
         param1.writeUnsignedInt(_sizeUncompressed);
         var _loc16_:ByteArray = new ByteArray();
         _loc16_.endian = "littleEndian";
         if(_SafeStr_5381 == "utf-8")
         {
            _loc16_.writeUTFBytes(_filename);
         }
         else
         {
            _loc16_.writeMultiByte(_filename,_SafeStr_5381);
         }
         var _loc9_:uint = _loc16_.position;
         for(var _loc10_ in _SafeStr_8172)
         {
            _loc7_ = _SafeStr_8172[_loc10_] as ByteArray;
            if(_loc7_ != null)
            {
               _loc16_.writeShort(uint(_loc10_));
               _loc16_.writeShort(_loc7_.length);
               _loc16_.writeBytes(_loc7_);
            }
         }
         if(param2)
         {
            if(!_hasAdler32)
            {
               _loc14_ = isCompressed;
               if(_loc14_)
               {
                  uncompress();
               }
               _adler32 = _SafeCls_3641.Adler32(_content,0,_content.length);
               _hasAdler32 = true;
               if(_loc14_)
               {
                  compress();
               }
            }
            _loc16_.writeShort(56026);
            _loc16_.writeShort(4);
            _loc16_.writeUnsignedInt(_adler32);
         }
         var _loc15_:uint = _loc16_.position - _loc9_;
         if(param3 && _SafeStr_9441.length > 0)
         {
            if(_SafeStr_5381 == "utf-8")
            {
               _loc16_.writeUTFBytes(_SafeStr_9441);
            }
            else
            {
               _loc16_.writeMultiByte(_SafeStr_9441,_SafeStr_5381);
            }
         }
         var _loc5_:uint = _loc16_.position - _loc9_ - _loc15_;
         param1.writeShort(_loc9_);
         param1.writeShort(_loc15_);
         if(param3)
         {
            param1.writeShort(_loc5_);
            param1.writeShort(0);
            param1.writeShort(0);
            param1.writeUnsignedInt(0);
            param1.writeUnsignedInt(param4);
         }
         if(_loc9_ + _loc15_ + _loc5_ > 0)
         {
            param1.writeBytes(_loc16_);
         }
         var _loc13_:uint = 0;
         if(!param3 && _content.length > 0)
         {
            if(isCompressed)
            {
               if(HAS_UNCOMPRESS || _SafeStr_7487)
               {
                  _loc13_ = _content.length;
                  param1.writeBytes(_content,0,_loc13_);
               }
               else
               {
                  _loc13_ = _content.length - 6;
                  param1.writeBytes(_content,2,_loc13_);
               }
            }
            else
            {
               _loc13_ = _content.length;
               param1.writeBytes(_content,0,_loc13_);
            }
         }
         var _loc12_:uint = 30 + _loc9_ + _loc15_ + _loc5_ + _loc13_;
         if(param3)
         {
            _loc12_ += 16;
         }
         return _loc12_;
      }
      
      internal function parse(param1:IDataInput) : Boolean
      {
         while(param1.bytesAvailable && _SafeStr_4663(param1))
         {
         }
         return _SafeStr_4663 === parseFileIdle;
      }
      
      protected function parseFileIdle(param1:IDataInput) : Boolean
      {
         return false;
      }
      
      protected function parseFileHead(param1:IDataInput) : Boolean
      {
         if(param1.bytesAvailable >= 30)
         {
            parseHead(param1);
            if(_sizeFilename + _SafeStr_7905 > 0)
            {
               _SafeStr_4663 = parseFileHeadExt;
            }
            else
            {
               _SafeStr_4663 = parseFileContent;
            }
            return true;
         }
         return false;
      }
      
      protected function parseFileHeadExt(param1:IDataInput) : Boolean
      {
         if(param1.bytesAvailable >= _sizeFilename + _SafeStr_7905)
         {
            parseHeadExt(param1);
            _SafeStr_4663 = parseFileContent;
            return true;
         }
         return false;
      }
      
      protected function parseFileContent(param1:IDataInput) : Boolean
      {
         var _loc2_:Boolean = true;
         if(_SafeStr_7992)
         {
            _SafeStr_4663 = parseFileIdle;
            _loc2_ = false;
         }
         else if(_sizeCompressed == 0)
         {
            _SafeStr_4663 = parseFileIdle;
         }
         else if(param1.bytesAvailable >= _sizeCompressed)
         {
            parseContent(param1);
            _SafeStr_4663 = parseFileIdle;
         }
         else
         {
            _loc2_ = false;
         }
         return _loc2_;
      }
      
      protected function parseHead(param1:IDataInput) : void
      {
         var _loc9_:uint = param1.readUnsignedShort();
         _SafeStr_7726 = _loc9_ >> 8;
         _versionNumber = Math.floor((_loc9_ & 0xFF) / 10) + "." + (_loc9_ & 0xFF) % 10;
         var _loc4_:uint = param1.readUnsignedShort();
         _SafeStr_6312 = param1.readUnsignedShort();
         _SafeStr_8564 = (_loc4_ & 1) !== 0;
         _SafeStr_7992 = (_loc4_ & 8) !== 0;
         _SafeStr_9945 = (_loc4_ & 0x20) !== 0;
         if((_loc4_ & 0x0320) !== 0)
         {
            _SafeStr_5381 = "utf-8";
         }
         if(_SafeStr_6312 === 6)
         {
            _SafeStr_10189 = (_loc4_ & 2) !== 0 ? 8192 : 4096;
            _implodeShannonFanoTrees = (_loc4_ & 4) !== 0 ? 3 : 2;
         }
         else if(_SafeStr_6312 === 8)
         {
            _SafeStr_9686 = (_loc4_ & 6) >> 1;
         }
         var _loc2_:uint = param1.readUnsignedShort();
         var _loc10_:uint = param1.readUnsignedShort();
         var _loc3_:int = _loc2_ & 0x1F;
         var _loc5_:int = (_loc2_ & 0x07E0) >> 5;
         var _loc6_:int = (_loc2_ & 0xF800) >> 11;
         var _loc11_:int = _loc10_ & 0x1F;
         var _loc7_:int = (_loc10_ & 0x01E0) >> 5;
         var _loc8_:int = ((_loc10_ & 0xFE00) >> 9) + 1980;
         _SafeStr_6343 = new Date(_loc8_,_loc7_ - 1,_loc11_,_loc6_,_loc5_,_loc3_,0);
         _crc32 = param1.readUnsignedInt();
         _sizeCompressed = param1.readUnsignedInt();
         _sizeUncompressed = param1.readUnsignedInt();
         _sizeFilename = param1.readUnsignedShort();
         _SafeStr_7905 = param1.readUnsignedShort();
      }
      
      protected function parseHeadExt(param1:IDataInput) : void
      {
         var _loc5_:* = 0;
         var _loc4_:* = 0;
         var _loc2_:ByteArray = null;
         if(_SafeStr_5381 == "utf-8")
         {
            _filename = param1.readUTFBytes(_sizeFilename);
         }
         else
         {
            _filename = param1.readMultiByte(_sizeFilename,_SafeStr_5381);
         }
         var _loc3_:uint = _SafeStr_7905;
         while(_loc3_ > 4)
         {
            _loc5_ = param1.readUnsignedShort();
            _loc4_ = param1.readUnsignedShort();
            if(_loc4_ > _loc3_)
            {
               throw new Error("Parse error in file " + _filename + ": Extra field data size too big.");
            }
            if(_loc5_ === 56026 && _loc4_ === 4)
            {
               _adler32 = param1.readUnsignedInt();
               _hasAdler32 = true;
            }
            else if(_loc4_ > 0)
            {
               _loc2_ = new ByteArray();
               param1.readBytes(_loc2_,0,_loc4_);
               _SafeStr_8172[_loc5_] = _loc2_;
            }
            _loc3_ -= _loc4_ + 4;
         }
         if(_loc3_ > 0)
         {
            param1.readBytes(new ByteArray(),0,_loc3_);
         }
      }
      
      internal function parseContent(param1:IDataInput) : void
      {
         var _loc2_:* = 0;
         if(_SafeStr_6312 === 8 && !_SafeStr_8564)
         {
            if(HAS_UNCOMPRESS || _SafeStr_7487)
            {
               param1.readBytes(_content,0,_sizeCompressed);
            }
            else
            {
               if(!_hasAdler32)
               {
                  throw new Error("Adler32 checksum not found.");
               }
               _content.writeByte(120);
               _loc2_ = uint(~_SafeStr_9686 << 6 & 0xC0);
               _loc2_ += 31 - (0x7800 | _loc2_) % 31;
               _content.writeByte(_loc2_);
               param1.readBytes(_content,2,_sizeCompressed);
               _content.position = _content.length;
               _content.writeUnsignedInt(_adler32);
            }
            isCompressed = true;
         }
         else
         {
            if(_SafeStr_6312 != 0)
            {
               throw new Error("Compression method " + _SafeStr_6312 + " is not supported.");
            }
            param1.readBytes(_content,0,_sizeCompressed);
            isCompressed = false;
         }
         _content.position = 0;
      }
      
      protected function compress() : void
      {
         if(!isCompressed)
         {
            if(_content.length > 0)
            {
               _content.position = 0;
               _sizeUncompressed = _content.length;
               if(_SafeStr_7487)
               {
                  _content.deflate();
                  _sizeCompressed = _content.length;
               }
               else if(HAS_UNCOMPRESS)
               {
                  _content.compress.apply(_content,["deflate"]);
                  _sizeCompressed = _content.length;
               }
               else
               {
                  _content.compress();
                  _sizeCompressed = _content.length - 6;
               }
               _content.position = 0;
               isCompressed = true;
            }
            else
            {
               _sizeCompressed = 0;
               _sizeUncompressed = 0;
            }
         }
      }
      
      protected function uncompress() : void
      {
         if(isCompressed && _content.length > 0)
         {
            _content.position = 0;
            if(_SafeStr_7487)
            {
               _content.inflate();
            }
            else if(HAS_UNCOMPRESS)
            {
               _content.uncompress.apply(_content,["deflate"]);
            }
            else
            {
               _content.uncompress();
            }
            _content.position = 0;
            isCompressed = false;
         }
      }
      
      public function toString() : String
      {
         return "[FZipFile]\n  name:" + _filename + "\n  date:" + _SafeStr_6343 + "\n  sizeCompressed:" + _sizeCompressed + "\n  sizeUncompressed:" + _sizeUncompressed + "\n  versionHost:" + _SafeStr_7726 + "\n  versionNumber:" + _versionNumber + "\n  compressionMethod:" + _SafeStr_6312 + "\n  encrypted:" + _SafeStr_8564 + "\n  hasDataDescriptor:" + _SafeStr_7992 + "\n  hasCompressedPatchedData:" + _SafeStr_9945 + "\n  filenameEncoding:" + _SafeStr_5381 + "\n  crc32:" + _crc32.toString(16) + "\n  adler32:" + _adler32.toString(16);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3641 = "_-J1Y"
 * @identifier _SafeStr_4663 = "_-B2k"
 * @identifier _SafeStr_5381 = "_-D1m"
 * @identifier _SafeStr_6312 = "_-W4"
 * @identifier _SafeStr_6343 = "_-g1S"
 * @identifier _SafeStr_7487 = "_-L2V"
 * @identifier _SafeStr_7726 = "_-214"
 * @identifier _SafeStr_7905 = "_-y1D"
 * @identifier _SafeStr_7992 = "_-nx"
 * @identifier _SafeStr_8172 = "_-ec"
 * @identifier _SafeStr_8564 = "_-32Z"
 * @identifier _SafeStr_9441 = "_-oS"
 * @identifier _SafeStr_9686 = "_-gr"
 * @identifier _SafeStr_9945 = "_-I1A"
 * @identifier _SafeStr_10189 = "_-I1e"
 */
