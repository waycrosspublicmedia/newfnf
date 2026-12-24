(() => {
  // Lua-vs-Haxe differential tracing (?trace): deterministic Math.random so both runs see the same random numbers.
  if (/[?&]trace(=|&|$)/.test(location.search)) { let s = 1; Math.random = () => { s |= 0; s = s + 0x6D2B79F5 | 0; let t = Math.imul(s ^ s >>> 15, 1 | s); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296; }; }
  var __create = Object.create;
  var __defProp = Object.defineProperty;
  var __getOwnPropDesc = Object.getOwnPropertyDescriptor;
  var __getOwnPropNames = Object.getOwnPropertyNames;
  var __getProtoOf = Object.getPrototypeOf;
  var __hasOwnProp = Object.prototype.hasOwnProperty;
  var __commonJS = (cb, mod) => function __require() {
    try {
      return mod || (0, cb[__getOwnPropNames(cb)[0]])((mod = { exports: {} }).exports, mod), mod.exports;
    } catch (e) {
      throw mod = 0, e;
    }
  };
  var __copyProps = (to, from, except, desc) => {
    if (from && typeof from === "object" || typeof from === "function") {
      for (let key of __getOwnPropNames(from))
        if (!__hasOwnProp.call(to, key) && key !== except)
          __defProp(to, key, { get: () => from[key], enumerable: !(desc = __getOwnPropDesc(from, key)) || desc.enumerable });
    }
    return to;
  };
  var __toESM = (mod, isNodeMode, target) => (target = mod != null ? __create(__getProtoOf(mod)) : {}, __copyProps(
    // If the importer is in node compatibility mode or this is not an ESM
    // file that has been converted to a CommonJS file using a Babel-
    // compatible transform (i.e. "__esModule" has not been set), then set
    // "default" to the CommonJS "module.exports" for node compatibility.
    isNodeMode || !mod || !mod.__esModule ? __defProp(target, "default", { value: mod, enumerable: true }) : target,
    mod
  ));

  // ../bfdi26-public-main/node_modules/fengari-web/dist/fengari-web.bundle.js
  var require_fengari_web_bundle = __commonJS({
    "../bfdi26-public-main/node_modules/fengari-web/dist/fengari-web.bundle.js"(exports, module) {
      module.exports = (function(t) {
        var e = {};
        function n(r) {
          if (e[r]) return e[r].exports;
          var a = e[r] = { i: r, l: false, exports: {} };
          return t[r].call(a.exports, a, a.exports, n), a.l = true, a.exports;
        }
        return n.m = t, n.c = e, n.d = function(t2, e2, r) {
          n.o(t2, e2) || Object.defineProperty(t2, e2, { enumerable: true, get: r });
        }, n.r = function(t2) {
          "undefined" != typeof Symbol && Symbol.toStringTag && Object.defineProperty(t2, Symbol.toStringTag, { value: "Module" }), Object.defineProperty(t2, "__esModule", { value: true });
        }, n.t = function(t2, e2) {
          if (1 & e2 && (t2 = n(t2)), 8 & e2) return t2;
          if (4 & e2 && "object" == typeof t2 && t2 && t2.__esModule) return t2;
          var r = /* @__PURE__ */ Object.create(null);
          if (n.r(r), Object.defineProperty(r, "default", { enumerable: true, value: t2 }), 2 & e2 && "string" != typeof t2) for (var a in t2) n.d(r, a, function(e3) {
            return t2[e3];
          }.bind(null, a));
          return r;
        }, n.n = function(t2) {
          var e2 = t2 && t2.__esModule ? function() {
            return t2.default;
          } : function() {
            return t2;
          };
          return n.d(e2, "a", e2), e2;
        }, n.o = function(t2, e2) {
          return Object.prototype.hasOwnProperty.call(t2, e2);
        }, n.p = "", n(n.s = 34);
      })([function(t, e, n) {
        "use strict";
        const r = n(5);
        t.exports.FENGARI_AUTHORS = r.FENGARI_AUTHORS, t.exports.FENGARI_COPYRIGHT = r.FENGARI_COPYRIGHT, t.exports.FENGARI_RELEASE = r.FENGARI_RELEASE, t.exports.FENGARI_VERSION = r.FENGARI_VERSION, t.exports.FENGARI_VERSION_MAJOR = r.FENGARI_VERSION_MAJOR, t.exports.FENGARI_VERSION_MINOR = r.FENGARI_VERSION_MINOR, t.exports.FENGARI_VERSION_NUM = r.FENGARI_VERSION_NUM, t.exports.FENGARI_VERSION_RELEASE = r.FENGARI_VERSION_RELEASE, t.exports.luastring_eq = r.luastring_eq, t.exports.luastring_indexOf = r.luastring_indexOf, t.exports.luastring_of = r.luastring_of, t.exports.to_jsstring = r.to_jsstring, t.exports.to_luastring = r.to_luastring, t.exports.to_uristring = r.to_uristring;
        const a = n(3), u = n(2), l = n(7), s = n(17);
        t.exports.luaconf = a, t.exports.lua = u, t.exports.lauxlib = l, t.exports.lualib = s;
      }, function(t, e, n) {
        "use strict";
        let r, a, u;
        if (r = "function" == typeof Uint8Array.from ? Uint8Array.from.bind(Uint8Array) : function(t2) {
          let e2 = 0, n2 = t2.length, r2 = new Uint8Array(n2);
          for (; n2 > e2; ) r2[e2] = t2[e2++];
          return r2;
        }, "function" == typeof new Uint8Array().indexOf) a = function(t2, e2, n2) {
          return t2.indexOf(e2, n2);
        };
        else {
          let t2 = [].indexOf;
          if (0 !== t2.call(new Uint8Array(1), 0)) throw Error("missing .indexOf");
          a = function(e2, n2, r2) {
            return t2.call(e2, n2, r2);
          };
        }
        u = "function" == typeof Uint8Array.of ? Uint8Array.of.bind(Uint8Array) : function() {
          return r(arguments);
        };
        const l = function(t2) {
          return t2 instanceof Uint8Array;
        }, s = "cannot convert invalid utf8 to javascript string", o = ";,/?:@&=+$abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789,-_.!~*'()#".split("").reduce(function(t2, e2) {
          return t2[e2.charCodeAt(0)] = true, t2;
        }, {}), i = {}, c = function(t2, e2) {
          if ("string" != typeof t2) throw new TypeError("to_luastring expects a javascript string");
          if (e2) {
            let e3 = i[t2];
            if (l(e3)) return e3;
          }
          let n2 = t2.length, a2 = Array(n2), u2 = 0;
          for (let e3 = 0; e3 < n2; ++e3) {
            let r2 = t2.charCodeAt(e3);
            if (r2 <= 127) a2[u2++] = r2;
            else if (r2 <= 2047) a2[u2++] = 192 | r2 >> 6, a2[u2++] = 128 | 63 & r2;
            else {
              if (r2 >= 55296 && r2 <= 56319 && e3 + 1 < n2) {
                let n3 = t2.charCodeAt(e3 + 1);
                n3 >= 56320 && n3 <= 57343 && (e3++, r2 = 1024 * (r2 - 55296) + n3 + 9216);
              }
              r2 <= 65535 ? (a2[u2++] = 224 | r2 >> 12, a2[u2++] = 128 | r2 >> 6 & 63, a2[u2++] = 128 | 63 & r2) : (a2[u2++] = 240 | r2 >> 18, a2[u2++] = 128 | r2 >> 12 & 63, a2[u2++] = 128 | r2 >> 6 & 63, a2[u2++] = 128 | 63 & r2);
            }
          }
          return a2 = r(a2), e2 && (i[t2] = a2), a2;
        };
        t.exports.luastring_from = r, t.exports.luastring_indexOf = a, t.exports.luastring_of = u, t.exports.is_luastring = l, t.exports.luastring_eq = function(t2, e2) {
          if (t2 !== e2) {
            let n2 = t2.length;
            if (n2 !== e2.length) return false;
            for (let r2 = 0; r2 < n2; r2++) if (t2[r2] !== e2[r2]) return false;
          }
          return true;
        }, t.exports.to_jsstring = function(t2, e2, n2, r2) {
          if (!l(t2)) throw new TypeError("to_jsstring expects a Uint8Array");
          n2 = void 0 === n2 ? t2.length : Math.min(t2.length, n2);
          let a2 = "";
          for (let u2 = void 0 !== e2 ? e2 : 0; u2 < n2; ) {
            let e3 = t2[u2++];
            if (e3 < 128) a2 += String.fromCharCode(e3);
            else if (e3 < 194 || e3 > 244) {
              if (!r2) throw RangeError(s);
              a2 += "\uFFFD";
            } else if (e3 <= 223) {
              if (u2 >= n2) {
                if (!r2) throw RangeError(s);
                a2 += "\uFFFD";
                continue;
              }
              let l2 = t2[u2++];
              if (128 != (192 & l2)) {
                if (!r2) throw RangeError(s);
                a2 += "\uFFFD";
                continue;
              }
              a2 += String.fromCharCode(((31 & e3) << 6) + (63 & l2));
            } else if (e3 <= 239) {
              if (u2 + 1 >= n2) {
                if (!r2) throw RangeError(s);
                a2 += "\uFFFD";
                continue;
              }
              let l2 = t2[u2++];
              if (128 != (192 & l2)) {
                if (!r2) throw RangeError(s);
                a2 += "\uFFFD";
                continue;
              }
              let o2 = t2[u2++];
              if (128 != (192 & o2)) {
                if (!r2) throw RangeError(s);
                a2 += "\uFFFD";
                continue;
              }
              let i2 = ((15 & e3) << 12) + ((63 & l2) << 6) + (63 & o2);
              if (i2 <= 65535) a2 += String.fromCharCode(i2);
              else {
                let t3 = 55296 + ((i2 -= 65536) >> 10), e4 = i2 % 1024 + 56320;
                a2 += String.fromCharCode(t3, e4);
              }
            } else {
              if (u2 + 2 >= n2) {
                if (!r2) throw RangeError(s);
                a2 += "\uFFFD";
                continue;
              }
              let l2 = t2[u2++];
              if (128 != (192 & l2)) {
                if (!r2) throw RangeError(s);
                a2 += "\uFFFD";
                continue;
              }
              let o2 = t2[u2++];
              if (128 != (192 & o2)) {
                if (!r2) throw RangeError(s);
                a2 += "\uFFFD";
                continue;
              }
              let i2 = t2[u2++];
              if (128 != (192 & i2)) {
                if (!r2) throw RangeError(s);
                a2 += "\uFFFD";
                continue;
              }
              let c2 = ((7 & e3) << 18) + ((63 & l2) << 12) + ((63 & o2) << 6) + (63 & i2), _2 = 55296 + ((c2 -= 65536) >> 10), f2 = c2 % 1024 + 56320;
              a2 += String.fromCharCode(_2, f2);
            }
          }
          return a2;
        }, t.exports.to_uristring = function(t2) {
          if (!l(t2)) throw new TypeError("to_uristring expects a Uint8Array");
          let e2 = "";
          for (let n2 = 0; n2 < t2.length; n2++) {
            let r2 = t2[n2];
            o[r2] ? e2 += String.fromCharCode(r2) : e2 += "%" + (r2 < 16 ? "0" : "") + r2.toString(16);
          }
          return e2;
        }, t.exports.to_luastring = c, t.exports.from_userstring = function(t2) {
          if (!l(t2)) {
            if ("string" != typeof t2) throw new TypeError("expects an array of bytes or javascript string");
            t2 = c(t2);
          }
          return t2;
        };
        const _ = c("\x1BLua");
        t.exports.LUA_SIGNATURE = _, t.exports.LUA_VERSION_MAJOR = "5", t.exports.LUA_VERSION_MINOR = "3", t.exports.LUA_VERSION_NUM = 503, t.exports.LUA_VERSION_RELEASE = "4", t.exports.LUA_VERSION = "Lua 5.3", t.exports.LUA_RELEASE = "Lua 5.3.4", t.exports.LUA_COPYRIGHT = "Lua 5.3.4  Copyright (C) 1994-2017 Lua.org, PUC-Rio", t.exports.LUA_AUTHORS = "R. Ierusalimschy, L. H. de Figueiredo, W. Celes";
        const f = { LUA_TNONE: -1, LUA_TNIL: 0, LUA_TBOOLEAN: 1, LUA_TLIGHTUSERDATA: 2, LUA_TNUMBER: 3, LUA_TSTRING: 4, LUA_TTABLE: 5, LUA_TFUNCTION: 6, LUA_TUSERDATA: 7, LUA_TTHREAD: 8, LUA_NUMTAGS: 9 };
        f.LUA_TSHRSTR = 0 | f.LUA_TSTRING, f.LUA_TLNGSTR = 16 | f.LUA_TSTRING, f.LUA_TNUMFLT = 0 | f.LUA_TNUMBER, f.LUA_TNUMINT = 16 | f.LUA_TNUMBER, f.LUA_TLCL = 0 | f.LUA_TFUNCTION, f.LUA_TLCF = 16 | f.LUA_TFUNCTION, f.LUA_TCCL = 32 | f.LUA_TFUNCTION;
        const { LUAI_MAXSTACK: p } = n(3), L = -p - 1e3;
        t.exports.LUA_HOOKCALL = 0, t.exports.LUA_HOOKCOUNT = 3, t.exports.LUA_HOOKLINE = 2, t.exports.LUA_HOOKRET = 1, t.exports.LUA_HOOKTAILCALL = 4, t.exports.LUA_MASKCALL = 1, t.exports.LUA_MASKCOUNT = 8, t.exports.LUA_MASKLINE = 4, t.exports.LUA_MASKRET = 2, t.exports.LUA_MINSTACK = 20, t.exports.LUA_MULTRET = -1, t.exports.LUA_OPADD = 0, t.exports.LUA_OPBAND = 7, t.exports.LUA_OPBNOT = 13, t.exports.LUA_OPBOR = 8, t.exports.LUA_OPBXOR = 9, t.exports.LUA_OPDIV = 5, t.exports.LUA_OPEQ = 0, t.exports.LUA_OPIDIV = 6, t.exports.LUA_OPLE = 2, t.exports.LUA_OPLT = 1, t.exports.LUA_OPMOD = 3, t.exports.LUA_OPMUL = 2, t.exports.LUA_OPPOW = 4, t.exports.LUA_OPSHL = 10, t.exports.LUA_OPSHR = 11, t.exports.LUA_OPSUB = 1, t.exports.LUA_OPUNM = 12, t.exports.LUA_REGISTRYINDEX = L, t.exports.LUA_RIDX_GLOBALS = 2, t.exports.LUA_RIDX_LAST = 2, t.exports.LUA_RIDX_MAINTHREAD = 1, t.exports.constant_types = f, t.exports.lua_Debug = class {
          constructor() {
            this.event = NaN, this.name = null, this.namewhat = null, this.what = null, this.source = null, this.currentline = NaN, this.linedefined = NaN, this.lastlinedefined = NaN, this.nups = NaN, this.nparams = NaN, this.isvararg = NaN, this.istailcall = NaN, this.short_src = null, this.i_ci = null;
          }
        }, t.exports.lua_upvalueindex = function(t2) {
          return L - t2;
        }, t.exports.thread_status = { LUA_OK: 0, LUA_YIELD: 1, LUA_ERRRUN: 2, LUA_ERRSYNTAX: 3, LUA_ERRMEM: 4, LUA_ERRGCMM: 5, LUA_ERRERR: 6 };
      }, function(t, e, n) {
        "use strict";
        const r = n(1), a = n(18), u = n(11), l = n(8), s = n(12);
        t.exports.LUA_AUTHORS = r.LUA_AUTHORS, t.exports.LUA_COPYRIGHT = r.LUA_COPYRIGHT, t.exports.LUA_ERRERR = r.thread_status.LUA_ERRERR, t.exports.LUA_ERRGCMM = r.thread_status.LUA_ERRGCMM, t.exports.LUA_ERRMEM = r.thread_status.LUA_ERRMEM, t.exports.LUA_ERRRUN = r.thread_status.LUA_ERRRUN, t.exports.LUA_ERRSYNTAX = r.thread_status.LUA_ERRSYNTAX, t.exports.LUA_HOOKCALL = r.LUA_HOOKCALL, t.exports.LUA_HOOKCOUNT = r.LUA_HOOKCOUNT, t.exports.LUA_HOOKLINE = r.LUA_HOOKLINE, t.exports.LUA_HOOKRET = r.LUA_HOOKRET, t.exports.LUA_HOOKTAILCALL = r.LUA_HOOKTAILCALL, t.exports.LUA_MASKCALL = r.LUA_MASKCALL, t.exports.LUA_MASKCOUNT = r.LUA_MASKCOUNT, t.exports.LUA_MASKLINE = r.LUA_MASKLINE, t.exports.LUA_MASKRET = r.LUA_MASKRET, t.exports.LUA_MINSTACK = r.LUA_MINSTACK, t.exports.LUA_MULTRET = r.LUA_MULTRET, t.exports.LUA_NUMTAGS = r.constant_types.LUA_NUMTAGS, t.exports.LUA_OK = r.thread_status.LUA_OK, t.exports.LUA_OPADD = r.LUA_OPADD, t.exports.LUA_OPBAND = r.LUA_OPBAND, t.exports.LUA_OPBNOT = r.LUA_OPBNOT, t.exports.LUA_OPBOR = r.LUA_OPBOR, t.exports.LUA_OPBXOR = r.LUA_OPBXOR, t.exports.LUA_OPDIV = r.LUA_OPDIV, t.exports.LUA_OPEQ = r.LUA_OPEQ, t.exports.LUA_OPIDIV = r.LUA_OPIDIV, t.exports.LUA_OPLE = r.LUA_OPLE, t.exports.LUA_OPLT = r.LUA_OPLT, t.exports.LUA_OPMOD = r.LUA_OPMOD, t.exports.LUA_OPMUL = r.LUA_OPMUL, t.exports.LUA_OPPOW = r.LUA_OPPOW, t.exports.LUA_OPSHL = r.LUA_OPSHL, t.exports.LUA_OPSHR = r.LUA_OPSHR, t.exports.LUA_OPSUB = r.LUA_OPSUB, t.exports.LUA_OPUNM = r.LUA_OPUNM, t.exports.LUA_REGISTRYINDEX = r.LUA_REGISTRYINDEX, t.exports.LUA_RELEASE = r.LUA_RELEASE, t.exports.LUA_RIDX_GLOBALS = r.LUA_RIDX_GLOBALS, t.exports.LUA_RIDX_LAST = r.LUA_RIDX_LAST, t.exports.LUA_RIDX_MAINTHREAD = r.LUA_RIDX_MAINTHREAD, t.exports.LUA_SIGNATURE = r.LUA_SIGNATURE, t.exports.LUA_TNONE = r.constant_types.LUA_TNONE, t.exports.LUA_TNIL = r.constant_types.LUA_TNIL, t.exports.LUA_TBOOLEAN = r.constant_types.LUA_TBOOLEAN, t.exports.LUA_TLIGHTUSERDATA = r.constant_types.LUA_TLIGHTUSERDATA, t.exports.LUA_TNUMBER = r.constant_types.LUA_TNUMBER, t.exports.LUA_TSTRING = r.constant_types.LUA_TSTRING, t.exports.LUA_TTABLE = r.constant_types.LUA_TTABLE, t.exports.LUA_TFUNCTION = r.constant_types.LUA_TFUNCTION, t.exports.LUA_TUSERDATA = r.constant_types.LUA_TUSERDATA, t.exports.LUA_TTHREAD = r.constant_types.LUA_TTHREAD, t.exports.LUA_VERSION = r.LUA_VERSION, t.exports.LUA_VERSION_MAJOR = r.LUA_VERSION_MAJOR, t.exports.LUA_VERSION_MINOR = r.LUA_VERSION_MINOR, t.exports.LUA_VERSION_NUM = r.LUA_VERSION_NUM, t.exports.LUA_VERSION_RELEASE = r.LUA_VERSION_RELEASE, t.exports.LUA_YIELD = r.thread_status.LUA_YIELD, t.exports.lua_Debug = r.lua_Debug, t.exports.lua_upvalueindex = r.lua_upvalueindex, t.exports.lua_absindex = a.lua_absindex, t.exports.lua_arith = a.lua_arith, t.exports.lua_atpanic = a.lua_atpanic, t.exports.lua_atnativeerror = a.lua_atnativeerror, t.exports.lua_call = a.lua_call, t.exports.lua_callk = a.lua_callk, t.exports.lua_checkstack = a.lua_checkstack, t.exports.lua_close = s.lua_close, t.exports.lua_compare = a.lua_compare, t.exports.lua_concat = a.lua_concat, t.exports.lua_copy = a.lua_copy, t.exports.lua_createtable = a.lua_createtable, t.exports.lua_dump = a.lua_dump, t.exports.lua_error = a.lua_error, t.exports.lua_gc = a.lua_gc, t.exports.lua_getallocf = a.lua_getallocf, t.exports.lua_getextraspace = a.lua_getextraspace, t.exports.lua_getfield = a.lua_getfield, t.exports.lua_getglobal = a.lua_getglobal, t.exports.lua_gethook = u.lua_gethook, t.exports.lua_gethookcount = u.lua_gethookcount, t.exports.lua_gethookmask = u.lua_gethookmask, t.exports.lua_geti = a.lua_geti, t.exports.lua_getinfo = u.lua_getinfo, t.exports.lua_getlocal = u.lua_getlocal, t.exports.lua_getmetatable = a.lua_getmetatable, t.exports.lua_getstack = u.lua_getstack, t.exports.lua_gettable = a.lua_gettable, t.exports.lua_gettop = a.lua_gettop, t.exports.lua_getupvalue = a.lua_getupvalue, t.exports.lua_getuservalue = a.lua_getuservalue, t.exports.lua_insert = a.lua_insert, t.exports.lua_isboolean = a.lua_isboolean, t.exports.lua_iscfunction = a.lua_iscfunction, t.exports.lua_isfunction = a.lua_isfunction, t.exports.lua_isinteger = a.lua_isinteger, t.exports.lua_islightuserdata = a.lua_islightuserdata, t.exports.lua_isnil = a.lua_isnil, t.exports.lua_isnone = a.lua_isnone, t.exports.lua_isnoneornil = a.lua_isnoneornil, t.exports.lua_isnumber = a.lua_isnumber, t.exports.lua_isproxy = a.lua_isproxy, t.exports.lua_isstring = a.lua_isstring, t.exports.lua_istable = a.lua_istable, t.exports.lua_isthread = a.lua_isthread, t.exports.lua_isuserdata = a.lua_isuserdata, t.exports.lua_isyieldable = l.lua_isyieldable, t.exports.lua_len = a.lua_len, t.exports.lua_load = a.lua_load, t.exports.lua_newstate = s.lua_newstate, t.exports.lua_newtable = a.lua_newtable, t.exports.lua_newthread = s.lua_newthread, t.exports.lua_newuserdata = a.lua_newuserdata, t.exports.lua_next = a.lua_next, t.exports.lua_pcall = a.lua_pcall, t.exports.lua_pcallk = a.lua_pcallk, t.exports.lua_pop = a.lua_pop, t.exports.lua_pushboolean = a.lua_pushboolean, t.exports.lua_pushcclosure = a.lua_pushcclosure, t.exports.lua_pushcfunction = a.lua_pushcfunction, t.exports.lua_pushfstring = a.lua_pushfstring, t.exports.lua_pushglobaltable = a.lua_pushglobaltable, t.exports.lua_pushinteger = a.lua_pushinteger, t.exports.lua_pushjsclosure = a.lua_pushjsclosure, t.exports.lua_pushjsfunction = a.lua_pushjsfunction, t.exports.lua_pushlightuserdata = a.lua_pushlightuserdata, t.exports.lua_pushliteral = a.lua_pushliteral, t.exports.lua_pushlstring = a.lua_pushlstring, t.exports.lua_pushnil = a.lua_pushnil, t.exports.lua_pushnumber = a.lua_pushnumber, t.exports.lua_pushstring = a.lua_pushstring, t.exports.lua_pushthread = a.lua_pushthread, t.exports.lua_pushvalue = a.lua_pushvalue, t.exports.lua_pushvfstring = a.lua_pushvfstring, t.exports.lua_rawequal = a.lua_rawequal, t.exports.lua_rawget = a.lua_rawget, t.exports.lua_rawgeti = a.lua_rawgeti, t.exports.lua_rawgetp = a.lua_rawgetp, t.exports.lua_rawlen = a.lua_rawlen, t.exports.lua_rawset = a.lua_rawset, t.exports.lua_rawseti = a.lua_rawseti, t.exports.lua_rawsetp = a.lua_rawsetp, t.exports.lua_register = a.lua_register, t.exports.lua_remove = a.lua_remove, t.exports.lua_replace = a.lua_replace, t.exports.lua_resume = l.lua_resume, t.exports.lua_rotate = a.lua_rotate, t.exports.lua_setallof = l.lua_setallof, t.exports.lua_setfield = a.lua_setfield, t.exports.lua_setglobal = a.lua_setglobal, t.exports.lua_sethook = u.lua_sethook, t.exports.lua_seti = a.lua_seti, t.exports.lua_setlocal = u.lua_setlocal, t.exports.lua_setmetatable = a.lua_setmetatable, t.exports.lua_settable = a.lua_settable, t.exports.lua_settop = a.lua_settop, t.exports.lua_setupvalue = a.lua_setupvalue, t.exports.lua_setuservalue = a.lua_setuservalue, t.exports.lua_status = a.lua_status, t.exports.lua_stringtonumber = a.lua_stringtonumber, t.exports.lua_toboolean = a.lua_toboolean, t.exports.lua_todataview = a.lua_todataview, t.exports.lua_tointeger = a.lua_tointeger, t.exports.lua_tointegerx = a.lua_tointegerx, t.exports.lua_tojsstring = a.lua_tojsstring, t.exports.lua_tolstring = a.lua_tolstring, t.exports.lua_tonumber = a.lua_tonumber, t.exports.lua_tonumberx = a.lua_tonumberx, t.exports.lua_topointer = a.lua_topointer, t.exports.lua_toproxy = a.lua_toproxy, t.exports.lua_tostring = a.lua_tostring, t.exports.lua_tothread = a.lua_tothread, t.exports.lua_touserdata = a.lua_touserdata, t.exports.lua_type = a.lua_type, t.exports.lua_typename = a.lua_typename, t.exports.lua_upvalueid = a.lua_upvalueid, t.exports.lua_upvaluejoin = a.lua_upvaluejoin, t.exports.lua_version = a.lua_version, t.exports.lua_xmove = a.lua_xmove, t.exports.lua_yield = l.lua_yield, t.exports.lua_yieldk = l.lua_yieldk, t.exports.lua_tocfunction = a.lua_tocfunction;
      }, function(t, e, n) {
        "use strict";
        const r = {}, { LUA_VERSION_MAJOR: a, LUA_VERSION_MINOR: u, to_luastring: l } = n(1);
        t.exports.LUA_PATH_SEP = ";";
        t.exports.LUA_PATH_MARK = "?";
        t.exports.LUA_EXEC_DIR = "!";
        const s = a + "." + u;
        t.exports.LUA_VDIR = s;
        {
          const e2 = "/";
          t.exports.LUA_DIRSEP = e2;
          const n2 = "./lua/" + s + "/";
          t.exports.LUA_LDIR = n2;
          const r2 = n2;
          t.exports.LUA_JSDIR = r2;
          const a2 = l(n2 + "?.lua;" + n2 + "?/init.lua;./?.lua;./?/init.lua");
          t.exports.LUA_PATH_DEFAULT = a2;
          const u2 = l(r2 + "?.js;" + r2 + "loadall.js;./?.js");
          t.exports.LUA_JSPATH_DEFAULT = u2;
        }
        const o = r.LUA_COMPAT_FLOATSTRING || false, i = r.LUAI_MAXSTACK || 1e6, c = r.LUA_IDSIZE || 59, _ = r.LUAL_BUFFERSIZE || 8192, f = function(t2, e2) {
          for (var n2 = Math.min(3, Math.ceil(Math.abs(e2) / 1023)), r2 = t2, a2 = 0; a2 < n2; a2++) r2 *= Math.pow(2, Math.floor((e2 + a2) / n2));
          return r2;
        };
        t.exports.LUAI_MAXSTACK = i, t.exports.LUA_COMPAT_FLOATSTRING = o, t.exports.LUA_IDSIZE = c, t.exports.LUA_INTEGER_FMT = "%d", t.exports.LUA_INTEGER_FRMLEN = "", t.exports.LUA_MAXINTEGER = 2147483647, t.exports.LUA_MININTEGER = -2147483648, t.exports.LUA_NUMBER_FMT = "%.14g", t.exports.LUA_NUMBER_FRMLEN = "", t.exports.LUAL_BUFFERSIZE = _, t.exports.frexp = function(t2) {
          if (0 === t2) return [t2, 0];
          var e2 = new DataView(new ArrayBuffer(8));
          e2.setFloat64(0, t2);
          var n2 = e2.getUint32(0) >>> 20 & 2047;
          0 === n2 && (e2.setFloat64(0, t2 * Math.pow(2, 64)), n2 = (e2.getUint32(0) >>> 20 & 2047) - 64);
          var r2 = n2 - 1022;
          return [f(t2, -r2), r2];
        }, t.exports.ldexp = f, t.exports.lua_getlocaledecpoint = function() {
          return 46;
        }, t.exports.lua_integer2str = function(t2) {
          return String(t2);
        }, t.exports.lua_number2str = function(t2) {
          return String(Number(t2.toPrecision(14)));
        }, t.exports.lua_numbertointeger = function(t2) {
          return t2 >= -2147483648 && t2 < 2147483648 && t2;
        }, t.exports.luai_apicheck = function(t2, e2) {
          if (!e2) throw Error(e2);
        };
      }, function(t, e, n) {
        "use strict";
        const { luai_apicheck: r } = n(3), a = function(t2) {
          if (!t2) throw Error("assertion failed");
        };
        t.exports.lua_assert = a, t.exports.luai_apicheck = r || function(t2, e2) {
          return a(e2);
        };
        t.exports.api_check = function(t2, e2, n2) {
          return r(t2, e2 && n2);
        };
        t.exports.LUAI_MAXCCALLS = 200;
        t.exports.LUA_MINBUFFER = 32;
        t.exports.luai_nummod = function(t2, e2, n2) {
          let r2 = e2 % n2;
          return r2 * n2 < 0 && (r2 += n2), r2;
        };
        t.exports.MAX_INT = 2147483647;
        t.exports.MIN_INT = -2147483648;
      }, function(t, e, n) {
        const r = n(1), a = "Fengari 0.1.4  Copyright (C) 2017-2018 B. Giannangeli, Daurnimator\nBased on: " + r.LUA_COPYRIGHT;
        t.exports.FENGARI_AUTHORS = "B. Giannangeli, Daurnimator", t.exports.FENGARI_COPYRIGHT = a, t.exports.FENGARI_RELEASE = "Fengari 0.1.4", t.exports.FENGARI_VERSION = "Fengari 0.1", t.exports.FENGARI_VERSION_MAJOR = "0", t.exports.FENGARI_VERSION_MINOR = "1", t.exports.FENGARI_VERSION_NUM = 1, t.exports.FENGARI_VERSION_RELEASE = "4", t.exports.is_luastring = r.is_luastring, t.exports.luastring_eq = r.luastring_eq, t.exports.luastring_from = r.luastring_from, t.exports.luastring_indexOf = r.luastring_indexOf, t.exports.luastring_of = r.luastring_of, t.exports.to_jsstring = r.to_jsstring, t.exports.to_luastring = r.to_luastring, t.exports.to_uristring = r.to_uristring, t.exports.from_userstring = r.from_userstring;
      }, function(t, e, n) {
        "use strict";
        const { LUA_OPADD: r, LUA_OPBAND: a, LUA_OPBNOT: u, LUA_OPBOR: l, LUA_OPBXOR: s, LUA_OPDIV: o, LUA_OPIDIV: i, LUA_OPMOD: c, LUA_OPMUL: _, LUA_OPPOW: f, LUA_OPSHL: p, LUA_OPSHR: L, LUA_OPSUB: h, LUA_OPUNM: d, constant_types: { LUA_NUMTAGS: A, LUA_TBOOLEAN: g, LUA_TCCL: T, LUA_TFUNCTION: x, LUA_TLCF: b, LUA_TLCL: O, LUA_TLIGHTUSERDATA: k, LUA_TLNGSTR: v, LUA_TNIL: E, LUA_TNUMBER: U, LUA_TNUMFLT: m, LUA_TNUMINT: N, LUA_TSHRSTR: R, LUA_TSTRING: S, LUA_TTABLE: w, LUA_TTHREAD: I, LUA_TUSERDATA: y }, from_userstring: M, luastring_indexOf: P, luastring_of: C, to_jsstring: D, to_luastring: V } = n(1), { lisdigit: B, lisprint: G, lisspace: K, lisxdigit: F } = n(22), j = n(11), H = n(8), X = n(12), { luaS_bless: z, luaS_new: Y } = n(10), J = n(9), { LUA_COMPAT_FLOATSTRING: Z, ldexp: q, lua_integer2str: W, lua_number2str: Q } = n(3), $ = n(15), { MAX_INT: tt, luai_nummod: et, lua_assert: nt } = n(4), rt = n(14), at = A, ut = A + 1;
        class lt {
          constructor(t2, e2) {
            this.type = t2, this.value = e2;
          }
          ttype() {
            return 63 & this.type;
          }
          ttnov() {
            return 15 & this.type;
          }
          checktag(t2) {
            return this.type === t2;
          }
          checktype(t2) {
            return this.ttnov() === t2;
          }
          ttisnumber() {
            return this.checktype(U);
          }
          ttisfloat() {
            return this.checktag(m);
          }
          ttisinteger() {
            return this.checktag(N);
          }
          ttisnil() {
            return this.checktag(E);
          }
          ttisboolean() {
            return this.checktag(g);
          }
          ttislightuserdata() {
            return this.checktag(k);
          }
          ttisstring() {
            return this.checktype(S);
          }
          ttisshrstring() {
            return this.checktag(R);
          }
          ttislngstring() {
            return this.checktag(v);
          }
          ttistable() {
            return this.checktag(w);
          }
          ttisfunction() {
            return this.checktype(x);
          }
          ttisclosure() {
            return (31 & this.type) === x;
          }
          ttisCclosure() {
            return this.checktag(T);
          }
          ttisLclosure() {
            return this.checktag(O);
          }
          ttislcf() {
            return this.checktag(b);
          }
          ttisfulluserdata() {
            return this.checktag(y);
          }
          ttisthread() {
            return this.checktag(I);
          }
          ttisdeadkey() {
            return this.checktag(ut);
          }
          l_isfalse() {
            return this.ttisnil() || this.ttisboolean() && false === this.value;
          }
          setfltvalue(t2) {
            this.type = m, this.value = t2;
          }
          chgfltvalue(t2) {
            nt(this.type == m), this.value = t2;
          }
          setivalue(t2) {
            this.type = N, this.value = t2;
          }
          chgivalue(t2) {
            nt(this.type == N), this.value = t2;
          }
          setnilvalue() {
            this.type = E, this.value = null;
          }
          setfvalue(t2) {
            this.type = b, this.value = t2;
          }
          setpvalue(t2) {
            this.type = k, this.value = t2;
          }
          setbvalue(t2) {
            this.type = g, this.value = t2;
          }
          setsvalue(t2) {
            this.type = v, this.value = t2;
          }
          setuvalue(t2) {
            this.type = y, this.value = t2;
          }
          setthvalue(t2) {
            this.type = I, this.value = t2;
          }
          setclLvalue(t2) {
            this.type = O, this.value = t2;
          }
          setclCvalue(t2) {
            this.type = T, this.value = t2;
          }
          sethvalue(t2) {
            this.type = w, this.value = t2;
          }
          setdeadvalue() {
            this.type = ut, this.value = null;
          }
          setfrom(t2) {
            this.type = t2.type, this.value = t2.value;
          }
          tsvalue() {
            return nt(this.ttisstring()), this.value;
          }
          svalue() {
            return this.tsvalue().getstr();
          }
          vslen() {
            return this.tsvalue().tsslen();
          }
          jsstring(t2, e2) {
            return D(this.svalue(), t2, e2, true);
          }
        }
        const st = function(t2, e2, n2) {
          t2.stack[e2].setsvalue(n2);
        }, ot = new lt(E, null);
        Object.freeze(ot), t.exports.luaO_nilobject = ot;
        class it {
          constructor(t2, e2) {
            this.id = t2.l_G.id_counter++, this.p = null, this.nupvalues = e2, this.upvals = new Array(e2);
          }
        }
        class ct {
          constructor(t2, e2, n2) {
            for (this.id = t2.l_G.id_counter++, this.f = e2, this.nupvalues = n2, this.upvalue = new Array(n2); n2--; ) this.upvalue[n2] = new lt(E, null);
          }
        }
        class _t {
          constructor(t2, e2) {
            this.id = t2.l_G.id_counter++, this.metatable = null, this.uservalue = new lt(E, null), this.len = e2, this.data = /* @__PURE__ */ Object.create(null);
          }
        }
        const ft = V("..."), pt = V('[string "'), Lt = V('"]'), ht = function(t2) {
          return B(t2) ? t2 - 48 : (223 & t2) - 55;
        }, dt = function(t2, e2) {
          let n2 = 1;
          if (nt(e2 <= 1114111), e2 < 128) t2[7] = e2;
          else {
            let r2 = 63;
            do {
              t2[8 - n2++] = 128 | 63 & e2, e2 >>= 6, r2 >>= 1;
            } while (e2 > r2);
            t2[8 - n2] = ~r2 << 1 | e2;
          }
          return n2;
        }, At = function(t2, e2) {
          let n2 = "x" === e2 ? (function(t3) {
            let e3, n3 = 0, r2 = 0, a2 = 0, u2 = 0, l2 = 0, s2 = false;
            for (; K(t3[n3]); ) n3++;
            if ((e3 = 45 === t3[n3]) ? n3++ : 43 === t3[n3] && n3++, 48 !== t3[n3] || 120 !== t3[n3 + 1] && 88 !== t3[n3 + 1]) return null;
            for (n3 += 2; ; n3++) if (46 === t3[n3]) {
              if (s2) break;
              s2 = true;
            } else {
              if (!F(t3[n3])) break;
              0 === a2 && 48 === t3[n3] ? u2++ : ++a2 <= 30 ? r2 = 16 * r2 + ht(t3[n3]) : l2++, s2 && l2--;
            }
            if (u2 + a2 === 0) return null;
            if (l2 *= 4, 112 === t3[n3] || 80 === t3[n3]) {
              let e4, r3 = 0;
              if ((e4 = 45 === t3[++n3]) ? n3++ : 43 === t3[n3] && n3++, !B(t3[n3])) return null;
              for (; B(t3[n3]); ) r3 = 10 * r3 + t3[n3++] - 48;
              e4 && (r3 = -r3), l2 += r3;
            }
            return e3 && (r2 = -r2), { n: q(r2, l2), i: n3 };
          })(t2) : (function(t3) {
            try {
              t3 = D(t3);
            } catch (t4) {
              return null;
            }
            let e3 = /^[\t\v\f \n\r]*[+-]?(?:[0-9]+\.?[0-9]*|\.[0-9]*)(?:[eE][+-]?[0-9]+)?/.exec(t3);
            if (!e3) return null;
            let n3 = parseFloat(e3[0]);
            return isNaN(n3) ? null : { n: n3, i: e3[0].length };
          })(t2);
          if (null === n2) return null;
          for (; K(t2[n2.i]); ) n2.i++;
          return n2.i === t2.length || 0 === t2[n2.i] ? n2 : null;
        }, gt = [46, 120, 88, 110, 78], Tt = { 46: ".", 120: "x", 88: "x", 110: "n", 78: "n" }, xt = Math.floor(tt / 10), bt = tt % 10, Ot = function(t2, e2) {
          let n2;
          if (e2.ttisinteger()) n2 = V(W(e2.value));
          else {
            let t3 = Q(e2.value);
            !Z && /^[-0123456789]+$/.test(t3) && (t3 += ".0"), n2 = V(t3);
          }
          e2.setsvalue(z(t2, n2));
        }, kt = function(t2, e2) {
          H.luaD_inctop(t2), st(t2, t2.top - 1, Y(t2, e2));
        }, vt = function(t2, e2, n2) {
          let r2, a2 = 0, u2 = 0, l2 = 0;
          for (; -1 != (r2 = P(e2, 37, u2)); ) {
            switch (kt(t2, e2.subarray(u2, r2)), e2[r2 + 1]) {
              case 115: {
                let e3 = n2[l2++];
                if (null === e3) e3 = V("(null)", true);
                else {
                  e3 = M(e3);
                  let t3 = P(e3, 0);
                  -1 !== t3 && (e3 = e3.subarray(0, t3));
                }
                kt(t2, e3);
                break;
              }
              case 99: {
                let e3 = n2[l2++];
                G(e3) ? kt(t2, C(e3)) : Et(t2, V("<\\%d>", true), e3);
                break;
              }
              case 100:
              case 73:
                H.luaD_inctop(t2), t2.stack[t2.top - 1].setivalue(n2[l2++]), Ot(t2, t2.stack[t2.top - 1]);
                break;
              case 102:
                H.luaD_inctop(t2), t2.stack[t2.top - 1].setfltvalue(n2[l2++]), Ot(t2, t2.stack[t2.top - 1]);
                break;
              case 112: {
                let e3 = n2[l2++];
                if (e3 instanceof X.lua_State || e3 instanceof J.Table || e3 instanceof _t || e3 instanceof it || e3 instanceof ct) kt(t2, V("0x" + e3.id.toString(16)));
                else switch (typeof e3) {
                  case "undefined":
                    kt(t2, V("undefined"));
                    break;
                  case "number":
                    kt(t2, V("Number(" + e3 + ")"));
                    break;
                  case "string":
                    kt(t2, V("String(" + JSON.stringify(e3) + ")"));
                    break;
                  case "boolean":
                    kt(t2, V(e3 ? "Boolean(true)" : "Boolean(false)"));
                    break;
                  case "object":
                    if (null === e3) {
                      kt(t2, V("null"));
                      break;
                    }
                  case "function": {
                    let n3 = t2.l_G.ids.get(e3);
                    n3 || (n3 = t2.l_G.id_counter++, t2.l_G.ids.set(e3, n3)), kt(t2, V("0x" + n3.toString(16)));
                    break;
                  }
                  default:
                    kt(t2, V("<id NYI>"));
                }
                break;
              }
              case 85: {
                let e3 = new Uint8Array(8), r3 = dt(e3, n2[l2++]);
                kt(t2, e3.subarray(8 - r3));
                break;
              }
              case 37:
                kt(t2, V("%", true));
                break;
              default:
                j.luaG_runerror(t2, V("invalid option '%%%c' to 'lua_pushfstring'"), e2[r2 + 1]);
            }
            a2 += 2, u2 = r2 + 2;
          }
          return H.luaD_checkstack(t2, 1), kt(t2, e2.subarray(u2)), a2 > 0 && $.luaV_concat(t2, a2 + 1), t2.stack[t2.top - 1].svalue();
        }, Et = function(t2, e2, ...n2) {
          return vt(t2, e2, n2);
        }, Ut = function(t2, e2, n2, o2) {
          switch (e2) {
            case r:
              return n2 + o2 | 0;
            case h:
              return n2 - o2 | 0;
            case _:
              return $.luaV_imul(n2, o2);
            case c:
              return $.luaV_mod(t2, n2, o2);
            case i:
              return $.luaV_div(t2, n2, o2);
            case a:
              return n2 & o2;
            case l:
              return n2 | o2;
            case s:
              return n2 ^ o2;
            case p:
              return $.luaV_shiftl(n2, o2);
            case L:
              return $.luaV_shiftl(n2, -o2);
            case d:
              return 0 - n2 | 0;
            case u:
              return -1 ^ n2;
            default:
              nt(0);
          }
        }, mt = function(t2, e2, n2, a2) {
          switch (e2) {
            case r:
              return n2 + a2;
            case h:
              return n2 - a2;
            case _:
              return n2 * a2;
            case o:
              return n2 / a2;
            case f:
              return Math.pow(n2, a2);
            case i:
              return Math.floor(n2 / a2);
            case d:
              return -n2;
            case c:
              return et(t2, n2, a2);
            default:
              nt(0);
          }
        };
        t.exports.CClosure = ct, t.exports.LClosure = it, t.exports.LUA_TDEADKEY = ut, t.exports.LUA_TPROTO = at, t.exports.LocVar = class {
          constructor() {
            this.varname = null, this.startpc = NaN, this.endpc = NaN;
          }
        }, t.exports.TValue = lt, t.exports.Udata = _t, t.exports.UTF8BUFFSZ = 8, t.exports.luaO_arith = function(t2, e2, n2, i2, c2) {
          let _2 = "number" == typeof c2 ? t2.stack[c2] : c2;
          switch (e2) {
            case a:
            case l:
            case s:
            case p:
            case L:
            case u: {
              let r2, a2;
              if (false !== (r2 = $.tointeger(n2)) && false !== (a2 = $.tointeger(i2))) return void _2.setivalue(Ut(t2, e2, r2, a2));
              break;
            }
            case o:
            case f: {
              let r2, a2;
              if (false !== (r2 = $.tonumber(n2)) && false !== (a2 = $.tonumber(i2))) return void _2.setfltvalue(mt(t2, e2, r2, a2));
              break;
            }
            default: {
              let r2, a2;
              if (n2.ttisinteger() && i2.ttisinteger()) return void _2.setivalue(Ut(t2, e2, n2.value, i2.value));
              if (false !== (r2 = $.tonumber(n2)) && false !== (a2 = $.tonumber(i2))) return void _2.setfltvalue(mt(t2, e2, r2, a2));
              break;
            }
          }
          nt(null !== t2), rt.luaT_trybinTM(t2, n2, i2, c2, e2 - r + rt.TMS.TM_ADD);
        }, t.exports.luaO_chunkid = function(t2, e2) {
          let n2, r2 = t2.length;
          if (61 === t2[0]) r2 < e2 ? (n2 = new Uint8Array(r2 - 1)).set(t2.subarray(1)) : (n2 = new Uint8Array(e2)).set(t2.subarray(1, e2 + 1));
          else if (64 === t2[0]) r2 <= e2 ? (n2 = new Uint8Array(r2 - 1)).set(t2.subarray(1)) : ((n2 = new Uint8Array(e2)).set(ft), e2 -= ft.length, n2.set(t2.subarray(r2 - e2), ft.length));
          else {
            n2 = new Uint8Array(e2);
            let a2 = P(t2, 10);
            n2.set(pt);
            let u2 = pt.length;
            r2 < (e2 -= pt.length + ft.length + Lt.length) && -1 === a2 ? (n2.set(t2, u2), u2 += t2.length) : (-1 !== a2 && (r2 = a2), r2 > e2 && (r2 = e2), n2.set(t2.subarray(0, r2), u2), u2 += r2, n2.set(ft, u2), u2 += ft.length), n2.set(Lt, u2), u2 += Lt.length, n2 = n2.subarray(0, u2);
          }
          return n2;
        }, t.exports.luaO_hexavalue = ht, t.exports.luaO_int2fb = function(t2) {
          let e2 = 0;
          if (t2 < 8) return t2;
          for (; t2 >= 128; ) t2 = t2 + 15 >> 4, e2 += 4;
          for (; t2 >= 16; ) t2 = t2 + 1 >> 1, e2++;
          return e2 + 1 << 3 | t2 - 8;
        }, t.exports.luaO_pushfstring = Et, t.exports.luaO_pushvfstring = vt, t.exports.luaO_str2num = function(t2, e2) {
          let n2 = (function(t3) {
            let e3, n3 = 0, r2 = 0, a2 = true;
            for (; K(t3[n3]); ) n3++;
            if ((e3 = 45 === t3[n3]) ? n3++ : 43 === t3[n3] && n3++, 48 !== t3[n3] || 120 !== t3[n3 + 1] && 88 !== t3[n3 + 1]) for (; n3 < t3.length && B(t3[n3]); n3++) {
              let u2 = t3[n3] - 48;
              if (r2 >= xt && (r2 > xt || u2 > bt + e3)) return null;
              r2 = 10 * r2 + u2 | 0, a2 = false;
            }
            else for (n3 += 2; n3 < t3.length && F(t3[n3]); n3++) r2 = 16 * r2 + ht(t3[n3]) | 0, a2 = false;
            for (; n3 < t3.length && K(t3[n3]); ) n3++;
            return a2 || n3 !== t3.length && 0 !== t3[n3] ? null : { n: 0 | (e3 ? -r2 : r2), i: n3 };
          })(t2);
          return null !== n2 ? (e2.setivalue(n2.n), n2.i + 1) : null !== (n2 = (function(t3) {
            let e3 = t3.length, n3 = 0;
            for (let r3 = 0; r3 < e3; r3++) {
              let e4 = t3[r3];
              if (-1 !== gt.indexOf(e4)) {
                n3 = e4;
                break;
              }
            }
            let r2 = Tt[n3];
            return "n" === r2 ? null : At(t3, r2);
          })(t2)) ? (e2.setfltvalue(n2.n), n2.i + 1) : 0;
        }, t.exports.luaO_tostring = Ot, t.exports.luaO_utf8esc = dt, t.exports.numarith = mt, t.exports.pushobj2s = function(t2, e2) {
          t2.stack[t2.top++] = new lt(e2.type, e2.value);
        }, t.exports.pushsvalue2s = function(t2, e2) {
          t2.stack[t2.top++] = new lt(v, e2);
        }, t.exports.setobjs2s = function(t2, e2, n2) {
          t2.stack[e2].setfrom(t2.stack[n2]);
        }, t.exports.setobj2s = function(t2, e2, n2) {
          t2.stack[e2].setfrom(n2);
        }, t.exports.setsvalue2s = st;
      }, function(t, e, n) {
        "use strict";
        const { LUAL_BUFFERSIZE: r } = n(3), { LUA_ERRERR: a, LUA_MULTRET: u, LUA_REGISTRYINDEX: l, LUA_SIGNATURE: s, LUA_TBOOLEAN: o, LUA_TLIGHTUSERDATA: i, LUA_TNIL: c, LUA_TNONE: _, LUA_TNUMBER: f, LUA_TSTRING: p, LUA_TTABLE: L, LUA_VERSION_NUM: h, lua_Debug: d, lua_absindex: A, lua_atpanic: g, lua_call: T, lua_checkstack: x, lua_concat: b, lua_copy: O, lua_createtable: k, lua_error: v, lua_getfield: E, lua_getinfo: U, lua_getmetatable: m, lua_getstack: N, lua_gettop: R, lua_insert: S, lua_isinteger: w, lua_isnil: I, lua_isnumber: y, lua_isstring: M, lua_istable: P, lua_len: C, lua_load: D, lua_newstate: V, lua_newtable: B, lua_next: G, lua_pcall: K, lua_pop: F, lua_pushboolean: j, lua_pushcclosure: H, lua_pushcfunction: X, lua_pushfstring: z, lua_pushinteger: Y, lua_pushliteral: J, lua_pushlstring: Z, lua_pushnil: q, lua_pushstring: W, lua_pushvalue: Q, lua_pushvfstring: $, lua_rawequal: tt, lua_rawget: et, lua_rawgeti: nt, lua_rawlen: rt, lua_rawseti: at, lua_remove: ut, lua_setfield: lt, lua_setglobal: st, lua_setmetatable: ot, lua_settop: it, lua_toboolean: ct, lua_tointeger: _t, lua_tointegerx: ft, lua_tojsstring: pt, lua_tolstring: Lt, lua_tonumber: ht, lua_tonumberx: dt, lua_topointer: At, lua_tostring: gt, lua_touserdata: Tt, lua_type: xt, lua_typename: bt, lua_version: Ot } = n(2), { from_userstring: kt, luastring_eq: vt, to_luastring: Et, to_uristring: Ut } = n(5), mt = a + 1, Nt = Et("_LOADED"), Rt = Et("_PRELOAD"), St = Et("FILE*"), wt = Et("__name"), It = Et("__tostring"), yt = new Uint8Array(0);
        class Mt {
          constructor() {
            this.L = null, this.b = yt, this.n = 0;
          }
        }
        const Pt = function(t2, e2, n2) {
          if (0 === n2 || !P(t2, -1)) return 0;
          for (q(t2); G(t2, -2); ) {
            if (xt(t2, -2) === p) {
              if (tt(t2, e2, -1)) return F(t2, 1), 1;
              if (Pt(t2, e2, n2 - 1)) return ut(t2, -2), J(t2, "."), S(t2, -2), b(t2, 3), 1;
            }
            F(t2, 1);
          }
          return 0;
        }, Ct = function(t2, e2) {
          let n2 = R(t2);
          if (U(t2, Et("f"), e2), E(t2, l, Nt), Pt(t2, n2 + 1, 2)) {
            let e3 = gt(t2, -1);
            return 95 === e3[0] && 71 === e3[1] && 46 === e3[2] && (W(t2, e3.subarray(3)), ut(t2, -2)), O(t2, -1, n2 + 1), F(t2, 2), 1;
          }
          return it(t2, n2), 0;
        }, Dt = function(t2, e2) {
          Ct(t2, e2) ? (z(t2, Et("function '%s'"), gt(t2, -1)), ut(t2, -2)) : 0 !== e2.namewhat.length ? z(t2, Et("%s '%s'"), e2.namewhat, e2.name) : e2.what && 109 === e2.what[0] ? J(t2, "main chunk") : e2.what && 76 === e2.what[0] ? z(t2, Et("function <%s:%d>"), e2.short_src, e2.linedefined) : J(t2, "?");
        }, Vt = function(t2) {
          let e2 = "PANIC: unprotected error in call to Lua API (" + pt(t2, -1) + ")";
          throw new Error(e2);
        }, Bt = function(t2, e2, n2) {
          let r2 = new d();
          return N(t2, 0, r2) ? (U(t2, Et("n"), r2), vt(r2.namewhat, Et("method")) && 0 === --e2 ? Ft(t2, Et("calling '%s' on bad self (%s)"), r2.name, n2) : (null === r2.name && (r2.name = Ct(t2, r2) ? gt(t2, -1) : Et("?")), Ft(t2, Et("bad argument #%d to '%s' (%s)"), e2, r2.name, n2))) : Ft(t2, Et("bad argument #%d (%s)"), e2, n2);
        }, Gt = function(t2, e2, n2) {
          let r2;
          r2 = _e(t2, e2, wt) === p ? gt(t2, -1) : xt(t2, e2) === i ? Et("light userdata", true) : Yt(t2, e2);
          let a2 = z(t2, Et("%s expected, got %s"), n2, r2);
          return Bt(t2, e2, a2);
        }, Kt = function(t2, e2) {
          let n2 = new d();
          N(t2, e2, n2) && (U(t2, Et("Sl", true), n2), n2.currentline > 0) ? z(t2, Et("%s:%d: "), n2.short_src, n2.currentline) : W(t2, Et(""));
        }, Ft = function(t2, e2, ...n2) {
          return Kt(t2, 1), $(t2, e2, n2), b(t2, 2), v(t2);
        }, jt = function(t2, e2, n2, r2) {
          if (e2) return j(t2, 1), 1;
          {
            let e3, a2;
            return q(t2), r2 ? (e3 = r2.message, a2 = -r2.errno) : (e3 = "Success", a2 = 0), n2 ? z(t2, Et("%s: %s"), n2, Et(e3)) : W(t2, Et(e3)), Y(t2, a2), 3;
          }
        }, Ht = function(t2, e2) {
          return E(t2, l, e2);
        }, Xt = function(t2, e2, n2) {
          let r2 = Tt(t2, e2);
          return null !== r2 && m(t2, e2) ? (Ht(t2, n2), tt(t2, -1, -2) || (r2 = null), F(t2, 2), r2) : null;
        }, zt = function(t2, e2, n2) {
          Gt(t2, e2, bt(t2, n2));
        }, Yt = function(t2, e2) {
          return bt(t2, xt(t2, e2));
        }, Jt = function(t2, e2) {
          let n2 = Lt(t2, e2);
          return null !== n2 && void 0 !== n2 || zt(t2, e2, p), n2;
        }, Zt = Jt, qt = function(t2, e2, n2) {
          return xt(t2, e2) <= 0 ? null === n2 ? null : kt(n2) : Jt(t2, e2);
        }, Wt = qt, Qt = function(t2, e2) {
          let n2 = dt(t2, e2);
          return false === n2 && zt(t2, e2, f), n2;
        }, $t = function(t2, e2) {
          let n2 = ft(t2, e2);
          return false === n2 && (function(t3, e3) {
            y(t3, e3) ? Bt(t3, e3, Et("number has no integer representation", true)) : zt(t3, e3, f);
          })(t2, e2), n2;
        }, te = function(t2, e2) {
          let n2 = t2.n + e2;
          if (t2.b.length < n2) {
            let e3 = Math.max(2 * t2.b.length, n2), r2 = new Uint8Array(e3);
            r2.set(t2.b), t2.b = r2;
          }
          return t2.b.subarray(t2.n, n2);
        }, ee = function(t2, e2) {
          e2.L = t2, e2.b = yt;
        }, ne = function(t2, e2, n2) {
          if (n2 > 0) {
            e2 = kt(e2), te(t2, n2).set(e2.subarray(0, n2)), ue(t2, n2);
          }
        }, re = function(t2, e2) {
          e2 = kt(e2), ne(t2, e2, e2.length);
        }, ae = function(t2) {
          Z(t2.L, t2.b, t2.n), t2.n = 0, t2.b = yt;
        }, ue = function(t2, e2) {
          t2.n += e2;
        }, le = function(t2, e2, n2, r2) {
          return xt(t2, n2) <= 0 ? r2 : e2(t2, n2);
        }, se = function(t2, e2) {
          let n2 = e2.string;
          return e2.string = null, n2;
        }, oe = function(t2, e2, n2, r2, a2) {
          return D(t2, se, { string: e2 }, r2, a2);
        }, ie = function(t2, e2, n2, r2) {
          return oe(t2, e2, 0, r2, null);
        }, ce = function(t2, e2) {
          return ie(t2, e2, e2.length, e2);
        }, _e = function(t2, e2, n2) {
          if (m(t2, e2)) {
            W(t2, n2);
            let e3 = et(t2, -2);
            return e3 === c ? F(t2, 2) : ut(t2, -2), e3;
          }
          return c;
        }, fe = function(t2, e2, n2) {
          return e2 = A(t2, e2), _e(t2, e2, n2) !== c && (Q(t2, e2), T(t2, 1, 1), true);
        }, pe = Et("%I"), Le = Et("%f"), he = function(t2, e2, n2) {
          var r2 = n2 >>> 0, a2 = e2.length, u2 = t2.length + 1 - a2;
          t: for (; r2 < u2; r2++) {
            for (let n3 = 0; n3 < a2; n3++) if (t2[r2 + n3] !== e2[n3]) continue t;
            return r2;
          }
          return -1;
        }, de = function(t2, e2, n2) {
          return E(t2, e2, n2) === L || (F(t2, 1), e2 = A(t2, e2), B(t2), Q(t2, -1), lt(t2, e2, n2), false);
        }, Ae = function(t2, e2, n2) {
          ge(t2, n2, Et("too many upvalues", true));
          for (let r2 in e2) {
            for (let e3 = 0; e3 < n2; e3++) Q(t2, -n2);
            H(t2, e2[r2], n2), lt(t2, -(n2 + 2), Et(r2));
          }
          F(t2, n2);
        }, ge = function(t2, e2, n2) {
          x(t2, e2) || (n2 ? Ft(t2, Et("stack overflow (%s)"), n2) : Ft(t2, Et("stack overflow", true)));
        }, Te = function(t2, e2, n2, r2) {
          let a2 = r2.message, u2 = gt(t2, n2).subarray(1);
          return z(t2, Et("cannot %s %s: %s"), Et(e2), u2, Et(a2)), ut(t2, n2), mt;
        };
        let xe;
        const be = [239, 187, 191], Oe = function(t2) {
          let e2 = (function(t3) {
            let e3;
            t3.n = 0;
            let n2 = 0;
            do {
              if (null === (e3 = xe(t3)) || e3 !== be[n2]) return e3;
              n2++, t3.buff[t3.n++] = e3;
            } while (n2 < be.length);
            return t3.n = 0, xe(t3);
          })(t2);
          if (35 === e2) {
            do {
              e2 = xe(t2);
            } while (e2 && 10 !== e2);
            return { skipped: true, c: xe(t2) };
          }
          return { skipped: false, c: e2 };
        };
        let ke;
        {
          class t2 {
            constructor() {
              this.n = NaN, this.f = null, this.buff = new Uint8Array(1024), this.pos = 0, this.err = void 0;
            }
          }
          const e2 = function(t3, e3) {
            let n2 = e3;
            if (null !== n2.f && n2.n > 0) {
              let t4 = n2.n;
              return n2.n = 0, n2.f = n2.f.subarray(n2.pos), n2.buff.subarray(0, t4);
            }
            let r2 = n2.f;
            return n2.f = null, r2;
          };
          xe = function(t3) {
            return t3.pos < t3.f.length ? t3.f[t3.pos++] : null;
          }, ke = function(n2, r2, a2) {
            let u2 = new t2(), l2 = R(n2) + 1;
            if (null === r2) throw new Error("Can't read stdin in the browser");
            {
              z(n2, Et("@%s"), r2);
              let t3 = Ut(r2), e3 = new XMLHttpRequest();
              if (e3.open("GET", t3, false), "undefined" == typeof window && (e3.responseType = "arraybuffer"), e3.send(), !(e3.status >= 200 && e3.status <= 299)) return u2.err = e3.status, Te(n2, "open", l2, { message: `${e3.status}: ${e3.statusText}` });
              "string" == typeof e3.response ? u2.f = Et(e3.response) : u2.f = new Uint8Array(e3.response);
            }
            let o2 = Oe(u2);
            o2.c === s[0] && r2 || o2.skipped && (u2.buff[u2.n++] = 10), null !== o2.c && (u2.buff[u2.n++] = o2.c);
            let i2 = D(n2, e2, u2, gt(n2, -1), a2), c2 = u2.err;
            return c2 ? (it(n2, l2), Te(n2, "read", l2, c2)) : (ut(n2, l2), i2);
          };
        }
        const ve = function(t2, e2) {
          return ke(t2, e2, null);
        }, Ee = function(t2, e2, n2) {
          let r2 = Ot(t2);
          72 != n2 && Ft(t2, Et("core and library have incompatible numeric types")), r2 != Ot(null) ? Ft(t2, Et("multiple Lua VMs detected")) : r2 !== e2 && Ft(t2, Et("version mismatch: app. needs %f, Lua core provides %f"), e2, r2);
        };
        t.exports.LUA_ERRFILE = mt, t.exports.LUA_FILEHANDLE = St, t.exports.LUA_LOADED_TABLE = Nt, t.exports.LUA_NOREF = -2, t.exports.LUA_PRELOAD_TABLE = Rt, t.exports.LUA_REFNIL = -1, t.exports.luaL_Buffer = Mt, t.exports.luaL_addchar = function(t2, e2) {
          te(t2, 1), t2.b[t2.n++] = e2;
        }, t.exports.luaL_addlstring = ne, t.exports.luaL_addsize = ue, t.exports.luaL_addstring = re, t.exports.luaL_addvalue = function(t2) {
          let e2 = t2.L, n2 = gt(e2, -1);
          ne(t2, n2, n2.length), F(e2, 1);
        }, t.exports.luaL_argcheck = function(t2, e2, n2, r2) {
          e2 || Bt(t2, n2, r2);
        }, t.exports.luaL_argerror = Bt, t.exports.luaL_buffinit = ee, t.exports.luaL_buffinitsize = function(t2, e2, n2) {
          return ee(t2, e2), te(e2, n2);
        }, t.exports.luaL_callmeta = fe, t.exports.luaL_checkany = function(t2, e2) {
          xt(t2, e2) === _ && Bt(t2, e2, Et("value expected", true));
        }, t.exports.luaL_checkinteger = $t, t.exports.luaL_checklstring = Jt, t.exports.luaL_checknumber = Qt, t.exports.luaL_checkoption = function(t2, e2, n2, r2) {
          let a2 = null !== n2 ? Wt(t2, e2, n2) : Zt(t2, e2);
          for (let t3 = 0; r2[t3]; t3++) if (vt(r2[t3], a2)) return t3;
          return Bt(t2, e2, z(t2, Et("invalid option '%s'"), a2));
        }, t.exports.luaL_checkstack = ge, t.exports.luaL_checkstring = Zt, t.exports.luaL_checktype = function(t2, e2, n2) {
          xt(t2, e2) !== n2 && zt(t2, e2, n2);
        }, t.exports.luaL_checkudata = function(t2, e2, n2) {
          let r2 = Xt(t2, e2, n2);
          return null === r2 && Gt(t2, e2, n2), r2;
        }, t.exports.luaL_checkversion = function(t2) {
          Ee(t2, h, 72);
        }, t.exports.luaL_checkversion_ = Ee, t.exports.luaL_dofile = function(t2, e2) {
          return ve(t2, e2) || K(t2, 0, u, 0);
        }, t.exports.luaL_dostring = function(t2, e2) {
          return ce(t2, e2) || K(t2, 0, u, 0);
        }, t.exports.luaL_error = Ft, t.exports.luaL_execresult = function(t2, e2) {
          let n2, r2;
          if (null === e2) return j(t2, 1), J(t2, "exit"), Y(t2, 0), 3;
          if (e2.status) n2 = "exit", r2 = e2.status;
          else {
            if (!e2.signal) return jt(t2, 0, null, e2);
            n2 = "signal", r2 = e2.signal;
          }
          return q(t2), J(t2, n2), Y(t2, r2), 3;
        }, t.exports.luaL_fileresult = jt, t.exports.luaL_getmetafield = _e, t.exports.luaL_getmetatable = Ht, t.exports.luaL_getsubtable = de, t.exports.luaL_gsub = function(t2, e2, n2, r2) {
          let a2, u2 = new Mt();
          for (ee(t2, u2); (a2 = he(e2, n2)) >= 0; ) ne(u2, e2, a2), re(u2, r2), e2 = e2.subarray(a2 + n2.length);
          return re(u2, e2), ae(u2), gt(t2, -1);
        }, t.exports.luaL_len = function(t2, e2) {
          C(t2, e2);
          let n2 = ft(t2, -1);
          return false === n2 && Ft(t2, Et("object length is not an integer", true)), F(t2, 1), n2;
        }, t.exports.luaL_loadbuffer = ie, t.exports.luaL_loadbufferx = oe, t.exports.luaL_loadfile = ve, t.exports.luaL_loadfilex = ke, t.exports.luaL_loadstring = ce, t.exports.luaL_newlib = function(t2, e2) {
          k(t2), Ae(t2, e2, 0);
        }, t.exports.luaL_newlibtable = function(t2) {
          k(t2);
        }, t.exports.luaL_newmetatable = function(t2, e2) {
          return Ht(t2, e2) !== c ? 0 : (F(t2, 1), k(t2, 0, 2), W(t2, e2), lt(t2, -2, wt), Q(t2, -1), lt(t2, l, e2), 1);
        }, t.exports.luaL_newstate = function() {
          let t2 = V();
          return t2 && g(t2, Vt), t2;
        }, t.exports.luaL_opt = le, t.exports.luaL_optinteger = function(t2, e2, n2) {
          return le(t2, $t, e2, n2);
        }, t.exports.luaL_optlstring = qt, t.exports.luaL_optnumber = function(t2, e2, n2) {
          return le(t2, Qt, e2, n2);
        }, t.exports.luaL_optstring = Wt, t.exports.luaL_prepbuffer = function(t2) {
          return te(t2, r);
        }, t.exports.luaL_prepbuffsize = te, t.exports.luaL_pushresult = ae, t.exports.luaL_pushresultsize = function(t2, e2) {
          ue(t2, e2), ae(t2);
        }, t.exports.luaL_ref = function(t2, e2) {
          let n2;
          return I(t2, -1) ? (F(t2, 1), -1) : (e2 = A(t2, e2), nt(t2, e2, 0), n2 = _t(t2, -1), F(t2, 1), 0 !== n2 ? (nt(t2, e2, n2), at(t2, e2, 0)) : n2 = rt(t2, e2) + 1, at(t2, e2, n2), n2);
        }, t.exports.luaL_requiref = function(t2, e2, n2, r2) {
          de(t2, l, Nt), E(t2, -1, e2), ct(t2, -1) || (F(t2, 1), X(t2, n2), W(t2, e2), T(t2, 1, 1), Q(t2, -1), lt(t2, -3, e2)), ut(t2, -2), r2 && (Q(t2, -1), st(t2, e2));
        }, t.exports.luaL_setfuncs = Ae, t.exports.luaL_setmetatable = function(t2, e2) {
          Ht(t2, e2), ot(t2, -2);
        }, t.exports.luaL_testudata = Xt, t.exports.luaL_tolstring = function(t2, e2) {
          if (fe(t2, e2, It)) M(t2, -1) || Ft(t2, Et("'__tostring' must return a string"));
          else switch (xt(t2, e2)) {
            case f:
              w(t2, e2) ? z(t2, pe, _t(t2, e2)) : z(t2, Le, ht(t2, e2));
              break;
            case p:
              Q(t2, e2);
              break;
            case o:
              J(t2, ct(t2, e2) ? "true" : "false");
              break;
            case c:
              J(t2, "nil");
              break;
            default: {
              let n2 = _e(t2, e2, wt), r2 = n2 === p ? gt(t2, -1) : Yt(t2, e2);
              z(t2, Et("%s: %p"), r2, At(t2, e2)), n2 !== c && ut(t2, -2);
              break;
            }
          }
          return Lt(t2, -1);
        }, t.exports.luaL_traceback = function(t2, e2, n2, r2) {
          let a2 = new d(), u2 = R(t2), l2 = (function(t3) {
            let e3 = new d(), n3 = 1, r3 = 1;
            for (; N(t3, r3, e3); ) n3 = r3, r3 *= 2;
            for (; n3 < r3; ) {
              let a3 = Math.floor((n3 + r3) / 2);
              N(t3, a3, e3) ? n3 = a3 + 1 : r3 = a3;
            }
            return r3 - 1;
          })(e2), s2 = l2 - r2 > 21 ? 10 : -1;
          for (n2 && z(t2, Et("%s\n"), n2), ge(t2, 10, null), J(t2, "stack traceback:"); N(e2, r2++, a2); ) 0 == s2-- ? (J(t2, "\n	..."), r2 = l2 - 11 + 1) : (U(e2, Et("Slnt", true), a2), z(t2, Et("\n	%s:"), a2.short_src), a2.currentline > 0 && J(t2, `${a2.currentline}:`), J(t2, " in "), Dt(t2, a2), a2.istailcall && J(t2, "\n	(...tail calls..)"), b(t2, R(t2) - u2));
          b(t2, R(t2) - u2);
        }, t.exports.luaL_typename = Yt, t.exports.luaL_unref = function(t2, e2, n2) {
          n2 >= 0 && (e2 = A(t2, e2), nt(t2, e2, 0), at(t2, e2, n2), Y(t2, n2), at(t2, e2, 0));
        }, t.exports.luaL_where = Kt, t.exports.lua_writestringerror = function() {
          for (let t2 = 0; t2 < arguments.length; t2++) {
            let e2 = arguments[t2];
            do {
              let t3 = /([^\n]*)\n?([\d\D]*)/.exec(e2);
              console.error(t3[1]), e2 = t3[2];
            } while ("" !== e2);
          }
        };
      }, function(t, e, n) {
        "use strict";
        const { LUA_HOOKCALL: r, LUA_HOOKRET: a, LUA_HOOKTAILCALL: u, LUA_MASKCALL: l, LUA_MASKLINE: s, LUA_MASKRET: o, LUA_MINSTACK: i, LUA_MULTRET: c, LUA_SIGNATURE: _, constant_types: { LUA_TCCL: f, LUA_TLCF: p, LUA_TLCL: L, LUA_TNIL: h }, thread_status: { LUA_ERRMEM: d, LUA_ERRERR: A, LUA_ERRRUN: g, LUA_ERRSYNTAX: T, LUA_OK: x, LUA_YIELD: b }, lua_Debug: O, luastring_indexOf: k, to_luastring: v } = n(1), E = n(18), U = n(11), m = n(13), { api_check: N, lua_assert: R, LUAI_MAXCCALLS: S } = n(4), w = n(6), I = n(16), y = n(23), M = n(12), { luaS_newliteral: P } = n(10), C = n(14), { LUAI_MAXSTACK: D } = n(3), V = n(36), B = n(15), { MBuffer: G } = n(19), K = function(t2, e2) {
          if (t2.top < e2) for (; t2.top < e2; ) t2.stack[t2.top++] = new w.TValue(h, null);
          else for (; t2.top > e2; ) delete t2.stack[--t2.top];
        }, F = function(t2, e2, n2) {
          let r2 = t2.top;
          for (; t2.top < n2 + 1; ) t2.stack[t2.top++] = new w.TValue(h, null);
          switch (e2) {
            case d:
              w.setsvalue2s(t2, n2, P(t2, "not enough memory"));
              break;
            case A:
              w.setsvalue2s(t2, n2, P(t2, "error in error handling"));
              break;
            default:
              w.setobjs2s(t2, n2, r2 - 1);
          }
          for (; t2.top > n2 + 1; ) delete t2.stack[--t2.top];
        }, j = D + 200, H = function(t2, e2) {
          R(e2 <= D || e2 == j), R(t2.stack_last == t2.stack.length - M.EXTRA_STACK), t2.stack.length = e2, t2.stack_last = e2 - M.EXTRA_STACK;
        }, X = function(t2, e2) {
          let n2 = t2.stack.length;
          if (n2 > D) nt(t2, A);
          else {
            let r2 = t2.top + e2 + M.EXTRA_STACK, a2 = 2 * n2;
            a2 > D && (a2 = D), a2 < r2 && (a2 = r2), a2 > D ? (H(t2, j), U.luaG_runerror(t2, v("stack overflow", true))) : H(t2, a2);
          }
        }, z = function(t2, e2) {
          t2.stack_last - t2.top <= e2 && X(t2, e2);
        }, Y = function(t2) {
          let e2 = (function(t3) {
            let e3 = t3.top;
            for (let n3 = t3.ci; null !== n3; n3 = n3.previous) e3 < n3.top && (e3 = n3.top);
            return R(e3 <= t3.stack_last), e3 + 1;
          })(t2), n2 = e2 + Math.floor(e2 / 8) + 2 * M.EXTRA_STACK;
          n2 > D && (n2 = D), t2.stack.length > D && M.luaE_freeCI(t2), e2 <= D - M.EXTRA_STACK && n2 < t2.stack.length && H(t2, n2);
        }, J = function(t2, e2, n2) {
          let a2 = t2.stack[e2];
          switch (a2.type) {
            case f:
            case p: {
              let u2 = a2.type === f ? a2.value.f : a2.value;
              z(t2, i);
              let s2 = M.luaE_extendCI(t2);
              s2.funcOff = e2, s2.nresults = n2, s2.func = a2, s2.top = t2.top + i, R(s2.top <= t2.stack_last), s2.callstatus = 0, t2.hookmask & l && W(t2, r, -1);
              let o2 = u2(t2);
              if ("number" != typeof o2 || o2 < 0 || (0 | o2) !== o2) throw Error("invalid return value from JS function (expected integer)");
              return E.api_checknelems(t2, o2), Z(t2, s2, t2.top - o2, o2), true;
            }
            case L: {
              let r2, u2 = a2.value.p, s2 = t2.top - e2 - 1, o2 = u2.maxstacksize;
              if (z(t2, o2), u2.is_vararg) r2 = $(t2, u2, s2);
              else {
                for (; s2 < u2.numparams; s2++) t2.stack[t2.top++] = new w.TValue(h, null);
                r2 = e2 + 1;
              }
              let i2 = M.luaE_extendCI(t2);
              return i2.funcOff = e2, i2.nresults = n2, i2.func = a2, i2.l_base = r2, i2.top = r2 + o2, K(t2, i2.top), i2.l_code = u2.code, i2.l_savedpc = 0, i2.callstatus = M.CIST_LUA, t2.hookmask & l && Q(t2, i2), false;
            }
            default:
              return z(t2, 1), tt(t2, e2, a2), J(t2, e2, n2);
          }
        }, Z = function(t2, e2, n2, r2) {
          let u2 = e2.nresults;
          t2.hookmask & (o | s) && (t2.hookmask & o && W(t2, a, -1), t2.oldpc = e2.previous.l_savedpc);
          let l2 = e2.funcOff;
          return t2.ci = e2.previous, t2.ci.next = null, q(t2, n2, l2, r2, u2);
        }, q = function(t2, e2, n2, r2, a2) {
          switch (a2) {
            case 0:
              break;
            case 1:
              0 === r2 ? t2.stack[n2].setnilvalue() : w.setobjs2s(t2, n2, e2);
              break;
            case c:
              for (let a3 = 0; a3 < r2; a3++) w.setobjs2s(t2, n2 + a3, e2 + a3);
              for (let e3 = t2.top; e3 >= n2 + r2; e3--) delete t2.stack[e3];
              return t2.top = n2 + r2, false;
            default: {
              let u3;
              if (a2 <= r2) for (u3 = 0; u3 < a2; u3++) w.setobjs2s(t2, n2 + u3, e2 + u3);
              else {
                for (u3 = 0; u3 < r2; u3++) w.setobjs2s(t2, n2 + u3, e2 + u3);
                for (; u3 < a2; u3++) n2 + u3 >= t2.top ? t2.stack[n2 + u3] = new w.TValue(h, null) : t2.stack[n2 + u3].setnilvalue();
              }
              break;
            }
          }
          let u2 = n2 + a2;
          for (let e3 = t2.top; e3 >= u2; e3--) delete t2.stack[e3];
          return t2.top = u2, true;
        }, W = function(t2, e2, n2) {
          let r2 = t2.hook;
          if (r2 && t2.allowhook) {
            let a2 = t2.ci, u2 = t2.top, l2 = a2.top, s2 = new O();
            s2.event = e2, s2.currentline = n2, s2.i_ci = a2, z(t2, i), a2.top = t2.top + i, R(a2.top <= t2.stack_last), t2.allowhook = 0, a2.callstatus |= M.CIST_HOOKED, r2(t2, s2), R(!t2.allowhook), t2.allowhook = 1, a2.top = l2, K(t2, u2), a2.callstatus &= ~M.CIST_HOOKED;
          }
        }, Q = function(t2, e2) {
          let n2 = r;
          e2.l_savedpc++, e2.previous.callstatus & M.CIST_LUA && e2.previous.l_code[e2.previous.l_savedpc - 1].opcode == I.OpCodesI.OP_TAILCALL && (e2.callstatus |= M.CIST_TAIL, n2 = u), W(t2, n2, -1), e2.l_savedpc--;
        }, $ = function(t2, e2, n2) {
          let r2, a2 = e2.numparams, u2 = t2.top - n2, l2 = t2.top;
          for (r2 = 0; r2 < a2 && r2 < n2; r2++) w.pushobj2s(t2, t2.stack[u2 + r2]), t2.stack[u2 + r2].setnilvalue();
          for (; r2 < a2; r2++) t2.stack[t2.top++] = new w.TValue(h, null);
          return l2;
        }, tt = function(t2, e2, n2) {
          let r2 = C.luaT_gettmbyobj(t2, n2, C.TMS.TM_CALL);
          r2.ttisfunction(r2) || U.luaG_typeerror(t2, n2, v("call", true)), w.pushobj2s(t2, t2.stack[t2.top - 1]);
          for (let n3 = t2.top - 2; n3 > e2; n3--) w.setobjs2s(t2, n3, n3 - 1);
          w.setobj2s(t2, e2, r2);
        }, et = function(t2, e2, n2) {
          ++t2.nCcalls >= S && (function(t3) {
            t3.nCcalls === S ? U.luaG_runerror(t3, v("JS stack overflow", true)) : t3.nCcalls >= S + (S >> 3) && nt(t3, A);
          })(t2), J(t2, e2, n2) || B.luaV_execute(t2), t2.nCcalls--;
        }, nt = function(t2, e2) {
          if (t2.errorJmp) throw t2.errorJmp.status = e2, t2.errorJmp;
          {
            let n2 = t2.l_G;
            if (t2.status = e2, !n2.mainthread.errorJmp) {
              let r2 = n2.panic;
              throw r2 && (F(t2, e2, t2.top), t2.ci.top < t2.top && (t2.ci.top = t2.top), r2(t2)), new Error(`Aborted ${e2}`);
            }
            n2.mainthread.stack[n2.mainthread.top++] = t2.stack[t2.top - 1], nt(n2.mainthread, e2);
          }
        }, rt = function(t2, e2, n2) {
          let r2 = t2.nCcalls, a2 = { status: x, previous: t2.errorJmp };
          t2.errorJmp = a2;
          try {
            e2(t2, n2);
          } catch (e3) {
            if (a2.status === x) {
              let n3 = t2.l_G.atnativeerror;
              if (n3) try {
                if (a2.status = x, E.lua_pushcfunction(t2, n3), E.lua_pushlightuserdata(t2, e3), _t(t2, t2.top - 2, 1), 0 !== t2.errfunc) {
                  let e4 = t2.errfunc;
                  w.pushobj2s(t2, t2.stack[t2.top - 1]), w.setobjs2s(t2, t2.top - 2, e4), _t(t2, t2.top - 2, 1);
                }
                a2.status = g;
              } catch (t3) {
                a2.status === x && (a2.status = -1);
              }
              else a2.status = -1;
            }
          }
          return t2.errorJmp = a2.previous, t2.nCcalls = r2, a2.status;
        }, at = function(t2, e2) {
          let n2 = t2.ci;
          R(null !== n2.c_k && 0 === t2.nny), R(n2.callstatus & M.CIST_YPCALL || e2 === b), n2.callstatus & M.CIST_YPCALL && (n2.callstatus &= ~M.CIST_YPCALL, t2.errfunc = n2.c_old_errfunc), n2.nresults === c && t2.ci.top < t2.top && (t2.ci.top = t2.top);
          let r2 = (0, n2.c_k)(t2, e2, n2.c_ctx);
          E.api_checknelems(t2, r2), Z(t2, n2, t2.top - r2, r2);
        }, ut = function(t2, e2) {
          for (null !== e2 && at(t2, e2); t2.ci !== t2.base_ci; ) t2.ci.callstatus & M.CIST_LUA ? (B.luaV_finishOp(t2), B.luaV_execute(t2)) : at(t2, b);
        }, lt = function(t2, e2) {
          let n2 = (function(t3) {
            for (let e3 = t3.ci; null !== e3; e3 = e3.previous) if (e3.callstatus & M.CIST_YPCALL) return e3;
            return null;
          })(t2);
          if (null === n2) return 0;
          let r2 = n2.extra;
          return m.luaF_close(t2, r2), F(t2, e2, r2), t2.ci = n2, t2.allowhook = n2.callstatus & M.CIST_OAH, t2.nny = 0, Y(t2), t2.errfunc = n2.c_old_errfunc, 1;
        }, st = function(t2, e2, n2) {
          let r2 = P(t2, e2);
          if (0 === n2) w.pushsvalue2s(t2, r2), N(t2, t2.top <= t2.ci.top, "stack overflow");
          else {
            for (let e3 = 1; e3 < n2; e3++) delete t2.stack[--t2.top];
            w.setsvalue2s(t2, t2.top - 1, r2);
          }
          return g;
        }, ot = function(t2, e2) {
          let n2 = t2.top - e2, r2 = t2.ci;
          t2.status === x ? J(t2, n2 - 1, c) || B.luaV_execute(t2) : (R(t2.status === b), t2.status = x, r2.funcOff = r2.extra, r2.func = t2.stack[r2.funcOff], r2.callstatus & M.CIST_LUA ? B.luaV_execute(t2) : (null !== r2.c_k && (e2 = r2.c_k(t2, b, r2.c_ctx), E.api_checknelems(t2, e2), n2 = t2.top - e2), Z(t2, r2, n2, e2)), ut(t2, null));
        }, it = function(t2, e2, n2, r2) {
          let a2 = t2.ci;
          return E.api_checknelems(t2, e2), t2.nny > 0 && (t2 !== t2.l_G.mainthread ? U.luaG_runerror(t2, v("attempt to yield across a JS-call boundary", true)) : U.luaG_runerror(t2, v("attempt to yield from outside a coroutine", true))), t2.status = b, a2.extra = a2.funcOff, a2.callstatus & M.CIST_LUA ? N(t2, null === r2, "hooks cannot continue after yielding") : (a2.c_k = r2, null !== r2 && (a2.c_ctx = n2), a2.funcOff = t2.top - e2 - 1, a2.func = t2.stack[a2.funcOff], nt(t2, b)), R(a2.callstatus & M.CIST_HOOKED), 0;
        }, ct = function(t2, e2, n2, r2, a2) {
          let u2 = t2.ci, l2 = t2.allowhook, s2 = t2.nny, o2 = t2.errfunc;
          t2.errfunc = a2;
          let i2 = rt(t2, e2, n2);
          return i2 !== x && (m.luaF_close(t2, r2), F(t2, i2, r2), t2.ci = u2, t2.allowhook = l2, t2.nny = s2, Y(t2)), t2.errfunc = o2, i2;
        }, _t = function(t2, e2, n2) {
          t2.nny++, et(t2, e2, n2), t2.nny--;
        };
        const ft = function(t2, e2, n2) {
          e2 && -1 === k(e2, n2[0]) && (w.luaO_pushfstring(t2, v("attempt to load a %s chunk (mode is '%s')"), n2, e2), nt(t2, T));
        }, pt = function(t2, e2) {
          let n2, r2 = e2.z.zgetc();
          r2 === _[0] ? (ft(t2, e2.mode, v("binary", true)), n2 = V.luaU_undump(t2, e2.z, e2.name)) : (ft(t2, e2.mode, v("text", true)), n2 = y.luaY_parser(t2, e2.z, e2.buff, e2.dyd, e2.name, r2)), R(n2.nupvalues === n2.p.upvalues.length), m.luaF_initupvals(t2, n2);
        };
        t.exports.adjust_top = K, t.exports.luaD_call = et, t.exports.luaD_callnoyield = _t, t.exports.luaD_checkstack = z, t.exports.luaD_growstack = X, t.exports.luaD_hook = W, t.exports.luaD_inctop = function(t2) {
          z(t2, 1), t2.stack[t2.top++] = new w.TValue(h, null);
        }, t.exports.luaD_pcall = ct, t.exports.luaD_poscall = Z, t.exports.luaD_precall = J, t.exports.luaD_protectedparser = function(t2, e2, n2, r2) {
          let a2 = new class {
            constructor(t3, e3, n3) {
              this.z = t3, this.buff = new G(), this.dyd = new y.Dyndata(), this.mode = n3, this.name = e3;
            }
          }(e2, n2, r2);
          t2.nny++;
          let u2 = ct(t2, pt, a2, t2.top, t2.errfunc);
          return t2.nny--, u2;
        }, t.exports.luaD_rawrunprotected = rt, t.exports.luaD_reallocstack = H, t.exports.luaD_throw = nt, t.exports.lua_isyieldable = function(t2) {
          return 0 === t2.nny;
        }, t.exports.lua_resume = function(t2, e2, n2) {
          let r2 = t2.nny;
          if (t2.status === x) {
            if (t2.ci !== t2.base_ci) return st(t2, "cannot resume non-suspended coroutine", n2);
          } else if (t2.status !== b) return st(t2, "cannot resume dead coroutine", n2);
          if (t2.nCcalls = e2 ? e2.nCcalls + 1 : 1, t2.nCcalls >= S) return st(t2, "JS stack overflow", n2);
          t2.nny = 0, E.api_checknelems(t2, t2.status === x ? n2 + 1 : n2);
          let a2 = rt(t2, ot, n2);
          if (-1 === a2) a2 = g;
          else {
            for (; a2 > b && lt(t2, a2); ) a2 = rt(t2, ut, a2);
            a2 > b ? (t2.status = a2, F(t2, a2, t2.top), t2.ci.top = t2.top) : R(a2 === t2.status);
          }
          return t2.nny = r2, t2.nCcalls--, R(t2.nCcalls === (e2 ? e2.nCcalls : 0)), a2;
        }, t.exports.lua_yield = function(t2, e2) {
          it(t2, e2, 0, null);
        }, t.exports.lua_yieldk = it;
      }, function(t, e, n) {
        "use strict";
        const { constant_types: { LUA_TBOOLEAN: r, LUA_TCCL: a, LUA_TLCF: u, LUA_TLCL: l, LUA_TLIGHTUSERDATA: s, LUA_TLNGSTR: o, LUA_TNIL: i, LUA_TNUMFLT: c, LUA_TNUMINT: _, LUA_TSHRSTR: f, LUA_TTABLE: p, LUA_TTHREAD: L, LUA_TUSERDATA: h }, to_luastring: d } = n(1), { lua_assert: A } = n(4), g = n(11), T = n(6), { luaS_hashlongstr: x, TString: b } = n(10), O = n(12);
        let k = /* @__PURE__ */ new WeakMap();
        const v = function(t2) {
          let e2 = k.get(t2);
          return e2 || (e2 = {}, k.set(t2, e2)), e2;
        }, E = function(t2, e2) {
          switch (e2.type) {
            case i:
              return g.luaG_runerror(t2, d("table index is nil", true));
            case c:
              if (isNaN(e2.value)) return g.luaG_runerror(t2, d("table index is NaN", true));
            case _:
            case r:
            case p:
            case l:
            case u:
            case a:
            case h:
            case L:
              return e2.value;
            case f:
            case o:
              return x(e2.tsvalue());
            case s: {
              let n2 = e2.value;
              switch (typeof n2) {
                case "string":
                  return "*" + n2;
                case "number":
                  return "#" + n2;
                case "boolean":
                  return n2 ? "?true" : "?false";
                case "function":
                  return v(n2);
                case "object":
                  if (n2 instanceof O.lua_State && n2.l_G === t2.l_G || n2 instanceof U || n2 instanceof T.Udata || n2 instanceof T.LClosure || n2 instanceof T.CClosure) return v(n2);
                default:
                  return n2;
              }
            }
            default:
              throw new Error("unknown key type: " + e2.type);
          }
        };
        class U {
          constructor(t2) {
            this.id = t2.l_G.id_counter++, this.strong = /* @__PURE__ */ new Map(), this.dead_strong = /* @__PURE__ */ new Map(), this.dead_weak = void 0, this.f = void 0, this.l = void 0, this.metatable = null, this.flags = -1;
          }
        }
        const m = function(t2, e2, n2, r2) {
          t2.dead_strong.clear(), t2.dead_weak = void 0;
          let a2 = null, u2 = { key: n2, value: r2, p: a2 = t2.l, n: void 0 };
          t2.f || (t2.f = u2), a2 && (a2.n = u2), t2.strong.set(e2, u2), t2.l = u2;
        }, N = function(t2, e2) {
          let n2 = t2.strong.get(e2);
          if (n2) {
            n2.key.setdeadvalue(), n2.value = void 0;
            let r2 = n2.n, a2 = n2.p;
            n2.p = void 0, a2 && (a2.n = r2), r2 && (r2.p = a2), t2.f === n2 && (t2.f = r2), t2.l === n2 && (t2.l = a2), t2.strong.delete(e2), !/* @__PURE__ */ (function(t3) {
              return "object" == typeof t3 ? null !== t3 : "function" == typeof t3;
            })(e2) ? t2.dead_strong.set(e2, n2) : (t2.dead_weak || (t2.dead_weak = /* @__PURE__ */ new WeakMap()), t2.dead_weak.set(e2, n2));
          }
        }, R = function(t2, e2) {
          let n2 = t2.strong.get(e2);
          return n2 ? n2.value : T.luaO_nilobject;
        }, S = function(t2, e2) {
          return A("number" == typeof e2 && (0 | e2) === e2), R(t2, e2);
        };
        t.exports.invalidateTMcache = function(t2) {
          t2.flags = 0;
        }, t.exports.luaH_get = function(t2, e2, n2) {
          return A(n2 instanceof T.TValue), n2.ttisnil() || n2.ttisfloat() && isNaN(n2.value) ? T.luaO_nilobject : R(e2, E(t2, n2));
        }, t.exports.luaH_getint = S, t.exports.luaH_getn = function(t2) {
          let e2 = 0, n2 = t2.strong.size + 1;
          for (; n2 - e2 > 1; ) {
            let r2 = Math.floor((e2 + n2) / 2);
            S(t2, r2).ttisnil() ? n2 = r2 : e2 = r2;
          }
          return e2;
        }, t.exports.luaH_getstr = function(t2, e2) {
          return A(e2 instanceof b), R(t2, x(e2));
        }, t.exports.luaH_setfrom = function(t2, e2, n2, r2) {
          A(n2 instanceof T.TValue);
          let a2 = E(t2, n2);
          if (r2.ttisnil()) return void N(e2, a2);
          let u2 = e2.strong.get(a2);
          if (u2) u2.value.setfrom(r2);
          else {
            let t3, u3 = n2.value;
            t3 = n2.ttisfloat() && (0 | u3) === u3 ? new T.TValue(_, u3) : new T.TValue(n2.type, u3);
            let l2 = new T.TValue(r2.type, r2.value);
            m(e2, a2, t3, l2);
          }
        }, t.exports.luaH_setint = function(t2, e2, n2) {
          A("number" == typeof e2 && (0 | e2) === e2 && n2 instanceof T.TValue);
          let r2 = e2;
          if (n2.ttisnil()) return void N(t2, r2);
          let a2 = t2.strong.get(r2);
          if (a2) a2.value.setfrom(n2);
          else {
            let a3 = new T.TValue(_, e2), u2 = new T.TValue(n2.type, n2.value);
            m(t2, r2, a3, u2);
          }
        }, t.exports.luaH_new = function(t2) {
          return new U(t2);
        }, t.exports.luaH_next = function(t2, e2, n2) {
          let r2, a2 = t2.stack[n2];
          if (a2.type === i) {
            if (!(r2 = e2.f)) return false;
          } else {
            let n3 = E(t2, a2);
            if (r2 = e2.strong.get(n3)) {
              if (!(r2 = r2.n)) return false;
            } else {
              if (!(r2 = e2.dead_weak && e2.dead_weak.get(n3) || e2.dead_strong.get(n3))) return g.luaG_runerror(t2, d("invalid key to 'next'"));
              do {
                if (!(r2 = r2.n)) return false;
              } while (r2.key.ttisdeadkey());
            }
          }
          return T.setobj2s(t2, n2, r2.key), T.setobj2s(t2, n2 + 1, r2.value), true;
        }, t.exports.Table = U;
      }, function(t, e, n) {
        "use strict";
        const { is_luastring: r, luastring_eq: a, luastring_from: u, to_luastring: l } = n(1), { lua_assert: s } = n(4);
        class o {
          constructor(t2, e2) {
            this.hash = null, this.realstring = e2;
          }
          getstr() {
            return this.realstring;
          }
          tsslen() {
            return this.realstring.length;
          }
        }
        const i = function(t2) {
          s(r(t2));
          let e2 = t2.length, n2 = "|";
          for (let r2 = 0; r2 < e2; r2++) n2 += t2[r2].toString(16);
          return n2;
        }, c = function(t2, e2) {
          return s(e2 instanceof Uint8Array), new o(t2, e2);
        };
        t.exports.luaS_eqlngstr = function(t2, e2) {
          return s(t2 instanceof o), s(e2 instanceof o), t2 == e2 || a(t2.realstring, e2.realstring);
        }, t.exports.luaS_hash = i, t.exports.luaS_hashlongstr = function(t2) {
          return s(t2 instanceof o), null === t2.hash && (t2.hash = i(t2.getstr())), t2.hash;
        }, t.exports.luaS_bless = c, t.exports.luaS_new = function(t2, e2) {
          return c(t2, u(e2));
        }, t.exports.luaS_newliteral = function(t2, e2) {
          return c(t2, l(e2));
        }, t.exports.TString = o;
      }, function(t, e, n) {
        "use strict";
        const { LUA_HOOKCOUNT: r, LUA_HOOKLINE: a, LUA_MASKCOUNT: u, LUA_MASKLINE: l, constant_types: { LUA_TBOOLEAN: s, LUA_TNIL: o, LUA_TTABLE: i }, thread_status: { LUA_ERRRUN: c, LUA_YIELD: _ }, from_userstring: f, luastring_eq: p, luastring_indexOf: L, to_luastring: h } = n(1), { api_check: d, lua_assert: A } = n(4), { LUA_IDSIZE: g } = n(3), T = n(18), x = n(8), b = n(13), O = n(20), k = n(6), v = n(16), E = n(12), U = n(9), m = n(14), N = n(15), R = function(t2) {
          return A(t2.callstatus & E.CIST_LUA), t2.l_savedpc - 1;
        }, S = function(t2) {
          return 0 !== t2.func.value.p.lineinfo.length ? t2.func.value.p.lineinfo[R(t2)] : -1;
        }, w = function(t2) {
          if (t2.status === _) {
            let e2 = t2.ci, n2 = e2.funcOff;
            e2.func = t2.stack[e2.extra], e2.funcOff = e2.extra, e2.extra = n2;
          }
        }, I = function(t2, e2) {
          A(e2 < t2.upvalues.length);
          let n2 = t2.upvalues[e2].name;
          return null === n2 ? h("?", true) : n2.getstr();
        }, y = function(t2, e2, n2) {
          let r2, a2 = null;
          if (e2.callstatus & E.CIST_LUA) {
            if (n2 < 0) return (function(t3, e3) {
              let n3 = t3.func.value.p.numparams;
              return e3 >= t3.l_base - t3.funcOff - n3 ? null : { pos: t3.funcOff + n3 + e3, name: h("(*vararg)", true) };
            })(e2, -n2);
            r2 = e2.l_base, a2 = b.luaF_getlocalname(e2.func.value.p, n2, R(e2));
          } else r2 = e2.funcOff + 1;
          if (null === a2) {
            if (!((e2 === t2.ci ? t2.top : e2.next.funcOff) - r2 >= n2 && n2 > 0)) return null;
            a2 = h("(*temporary)", true);
          }
          return { pos: r2 + (n2 - 1), name: a2 };
        }, M = function(t2, e2) {
          if (null === e2 || e2 instanceof k.CClosure) t2.source = h("=[JS]", true), t2.linedefined = -1, t2.lastlinedefined = -1, t2.what = h("J", true);
          else {
            let n2 = e2.p;
            t2.source = n2.source ? n2.source.getstr() : h("=?", true), t2.linedefined = n2.linedefined, t2.lastlinedefined = n2.lastlinedefined, t2.what = 0 === t2.linedefined ? h("main", true) : h("Lua", true);
          }
          t2.short_src = k.luaO_chunkid(t2.source, g);
        }, P = function(t2, e2) {
          let n2 = { name: null, funcname: null };
          return null === e2 ? null : e2.callstatus & E.CIST_FIN ? (n2.name = h("__gc", true), n2.funcname = h("metamethod", true), n2) : !(e2.callstatus & E.CIST_TAIL) && e2.previous.callstatus & E.CIST_LUA ? B(t2, e2.previous) : null;
        }, C = function(t2, e2, n2) {
          let r2 = { name: null, funcname: null };
          if (v.ISK(n2)) {
            let e3 = t2.k[v.INDEXK(n2)];
            if (e3.ttisstring()) return r2.name = e3.svalue(), r2;
          } else {
            let r3 = V(t2, e2, n2);
            if (r3 && 99 === r3.funcname[0]) return r3;
          }
          return r2.name = h("?", true), r2;
        }, D = function(t2, e2) {
          return t2 < e2 ? -1 : t2;
        }, V = function(t2, e2, n2) {
          let r2 = { name: b.luaF_getlocalname(t2, n2 + 1, e2), funcname: null };
          if (r2.name) return r2.funcname = h("local", true), r2;
          let a2 = (function(t3, e3, n3) {
            let r3 = -1, a3 = 0, u3 = v.OpCodesI;
            for (let l2 = 0; l2 < e3; l2++) {
              let s2 = t3.code[l2], o2 = s2.A;
              switch (s2.opcode) {
                case u3.OP_LOADNIL: {
                  let t4 = s2.B;
                  o2 <= n3 && n3 <= o2 + t4 && (r3 = D(l2, a3));
                  break;
                }
                case u3.OP_TFORCALL:
                  n3 >= o2 + 2 && (r3 = D(l2, a3));
                  break;
                case u3.OP_CALL:
                case u3.OP_TAILCALL:
                  n3 >= o2 && (r3 = D(l2, a3));
                  break;
                case u3.OP_JMP: {
                  let t4 = l2 + 1 + s2.sBx;
                  l2 < t4 && t4 <= e3 && t4 > a3 && (a3 = t4);
                  break;
                }
                default:
                  v.testAMode(s2.opcode) && n3 === o2 && (r3 = D(l2, a3));
              }
            }
            return r3;
          })(t2, e2, n2), u2 = v.OpCodesI;
          if (-1 !== a2) {
            let e3 = t2.code[a2];
            switch (e3.opcode) {
              case u2.OP_MOVE: {
                let n3 = e3.B;
                if (n3 < e3.A) return V(t2, a2, n3);
                break;
              }
              case u2.OP_GETTABUP:
              case u2.OP_GETTABLE: {
                let n3 = e3.C, l2 = e3.B, s2 = e3.opcode === u2.OP_GETTABLE ? b.luaF_getlocalname(t2, l2 + 1, a2) : I(t2, l2);
                return r2.name = C(t2, a2, n3).name, r2.funcname = s2 && p(s2, O.LUA_ENV) ? h("global", true) : h("field", true), r2;
              }
              case u2.OP_GETUPVAL:
                return r2.name = I(t2, e3.B), r2.funcname = h("upvalue", true), r2;
              case u2.OP_LOADK:
              case u2.OP_LOADKX: {
                let n3 = e3.opcode === u2.OP_LOADK ? e3.Bx : t2.code[a2 + 1].Ax;
                if (t2.k[n3].ttisstring()) return r2.name = t2.k[n3].svalue(), r2.funcname = h("constant", true), r2;
                break;
              }
              case u2.OP_SELF: {
                let n3 = e3.C;
                return r2.name = C(t2, a2, n3).name, r2.funcname = h("method", true), r2;
              }
            }
          }
          return null;
        }, B = function(t2, e2) {
          let n2 = { name: null, funcname: null }, r2 = 0, a2 = e2.func.value.p, u2 = R(e2), l2 = a2.code[u2], s2 = v.OpCodesI;
          if (e2.callstatus & E.CIST_HOOKED) return n2.name = h("?", true), n2.funcname = h("hook", true), n2;
          switch (l2.opcode) {
            case s2.OP_CALL:
            case s2.OP_TAILCALL:
              return V(a2, u2, l2.A);
            case s2.OP_TFORCALL:
              return n2.name = h("for iterator", true), n2.funcname = h("for iterator", true), n2;
            case s2.OP_SELF:
            case s2.OP_GETTABUP:
            case s2.OP_GETTABLE:
              r2 = m.TMS.TM_INDEX;
              break;
            case s2.OP_SETTABUP:
            case s2.OP_SETTABLE:
              r2 = m.TMS.TM_NEWINDEX;
              break;
            case s2.OP_ADD:
              r2 = m.TMS.TM_ADD;
              break;
            case s2.OP_SUB:
              r2 = m.TMS.TM_SUB;
              break;
            case s2.OP_MUL:
              r2 = m.TMS.TM_MUL;
              break;
            case s2.OP_MOD:
              r2 = m.TMS.TM_MOD;
              break;
            case s2.OP_POW:
              r2 = m.TMS.TM_POW;
              break;
            case s2.OP_DIV:
              r2 = m.TMS.TM_DIV;
              break;
            case s2.OP_IDIV:
              r2 = m.TMS.TM_IDIV;
              break;
            case s2.OP_BAND:
              r2 = m.TMS.TM_BAND;
              break;
            case s2.OP_BOR:
              r2 = m.TMS.TM_BOR;
              break;
            case s2.OP_BXOR:
              r2 = m.TMS.TM_BXOR;
              break;
            case s2.OP_SHL:
              r2 = m.TMS.TM_SHL;
              break;
            case s2.OP_SHR:
              r2 = m.TMS.TM_SHR;
              break;
            case s2.OP_UNM:
              r2 = m.TMS.TM_UNM;
              break;
            case s2.OP_BNOT:
              r2 = m.TMS.TM_BNOT;
              break;
            case s2.OP_LEN:
              r2 = m.TMS.TM_LEN;
              break;
            case s2.OP_CONCAT:
              r2 = m.TMS.TM_CONCAT;
              break;
            case s2.OP_EQ:
              r2 = m.TMS.TM_EQ;
              break;
            case s2.OP_LT:
              r2 = m.TMS.TM_LT;
              break;
            case s2.OP_LE:
              r2 = m.TMS.TM_LE;
              break;
            default:
              return null;
          }
          return n2.name = t2.l_G.tmname[r2].getstr(), n2.funcname = h("metamethod", true), n2;
        }, G = function(t2, e2) {
          let n2 = t2.ci, r2 = null;
          if (n2.callstatus & E.CIST_LUA) {
            r2 = (function(t3, e3, n3) {
              let r3 = e3.func.value;
              for (let t4 = 0; t4 < r3.nupvalues; t4++) if (r3.upvals[t4] === n3) return { name: I(r3.p, t4), funcname: h("upvalue", true) };
              return null;
            })(0, n2, e2);
            let a2 = (function(t3, e3, n3) {
              for (let r3 = e3.l_base; r3 < e3.top; r3++) if (t3.stack[r3] === n3) return r3;
              return false;
            })(t2, n2, e2);
            !r2 && a2 && (r2 = V(n2.func.value.p, R(n2), a2 - n2.l_base));
          }
          return r2 ? k.luaO_pushfstring(t2, h(" (%s '%s')", true), r2.funcname, r2.name) : h("", true);
        }, K = function(t2, e2, n2) {
          let r2 = m.luaT_objtypename(t2, e2);
          j(t2, h("attempt to %s a %s value%s", true), n2, r2, G(t2, e2));
        }, F = function(t2, e2, n2, r2) {
          let a2;
          return a2 = n2 ? k.luaO_chunkid(n2.getstr(), g) : h("?", true), k.luaO_pushfstring(t2, h("%s:%d: %s", true), a2, r2, e2);
        }, j = function(t2, e2, ...n2) {
          let r2 = t2.ci, a2 = k.luaO_pushvfstring(t2, e2, n2);
          r2.callstatus & E.CIST_LUA && F(t2, a2, r2.func.value.p.source, S(r2)), H(t2);
        }, H = function(t2) {
          if (0 !== t2.errfunc) {
            let e2 = t2.errfunc;
            k.pushobj2s(t2, t2.stack[t2.top - 1]), k.setobjs2s(t2, t2.top - 2, e2), x.luaD_callnoyield(t2, t2.top - 2, 1);
          }
          x.luaD_throw(t2, c);
        };
        t.exports.luaG_addinfo = F, t.exports.luaG_concaterror = function(t2, e2, n2) {
          (e2.ttisstring() || N.cvt2str(e2)) && (e2 = n2), K(t2, e2, h("concatenate", true));
        }, t.exports.luaG_errormsg = H, t.exports.luaG_opinterror = function(t2, e2, n2, r2) {
          false === N.tonumber(e2) && (n2 = e2), K(t2, n2, r2);
        }, t.exports.luaG_ordererror = function(t2, e2, n2) {
          let r2 = m.luaT_objtypename(t2, e2), a2 = m.luaT_objtypename(t2, n2);
          p(r2, a2) ? j(t2, h("attempt to compare two %s values", true), r2) : j(t2, h("attempt to compare %s with %s", true), r2, a2);
        }, t.exports.luaG_runerror = j, t.exports.luaG_tointerror = function(t2, e2, n2) {
          false === N.tointeger(e2) && (n2 = e2), j(t2, h("number%s has no integer representation", true), G(t2, n2));
        }, t.exports.luaG_traceexec = function(t2) {
          let e2 = t2.ci, n2 = t2.hookmask, s2 = 0 == --t2.hookcount && n2 & u;
          if (s2) t2.hookcount = t2.basehookcount;
          else if (!(n2 & l)) return;
          if (e2.callstatus & E.CIST_HOOKYIELD) e2.callstatus &= ~E.CIST_HOOKYIELD;
          else {
            if (s2 && x.luaD_hook(t2, r, -1), n2 & l) {
              let n3 = e2.func.value.p, r2 = e2.l_savedpc - 1, u2 = 0 !== n3.lineinfo.length ? n3.lineinfo[r2] : -1;
              (0 === r2 || e2.l_savedpc <= t2.oldpc || u2 !== (0 !== n3.lineinfo.length ? n3.lineinfo[t2.oldpc - 1] : -1)) && x.luaD_hook(t2, a, u2);
            }
            t2.oldpc = e2.l_savedpc, t2.status === _ && (s2 && (t2.hookcount = 1), e2.l_savedpc--, e2.callstatus |= E.CIST_HOOKYIELD, e2.funcOff = t2.top - 1, e2.func = t2.stack[e2.funcOff], x.luaD_throw(t2, _));
          }
        }, t.exports.luaG_typeerror = K, t.exports.lua_gethook = function(t2) {
          return t2.hook;
        }, t.exports.lua_gethookcount = function(t2) {
          return t2.basehookcount;
        }, t.exports.lua_gethookmask = function(t2) {
          return t2.hookmask;
        }, t.exports.lua_getinfo = function(t2, e2, n2) {
          let r2, a2, u2, l2;
          return e2 = f(e2), w(t2), 62 === e2[0] ? (u2 = null, l2 = t2.stack[t2.top - 1], d(t2, l2.ttisfunction(), "function expected"), e2 = e2.subarray(1), t2.top--) : (l2 = (u2 = n2.i_ci).func, A(u2.func.ttisfunction())), r2 = (function(t3, e3, n3, r3, a3) {
            let u3 = 1;
            for (; e3.length > 0; e3 = e3.subarray(1)) switch (e3[0]) {
              case 83:
                M(n3, r3);
                break;
              case 108:
                n3.currentline = a3 && a3.callstatus & E.CIST_LUA ? S(a3) : -1;
                break;
              case 117:
                n3.nups = null === r3 ? 0 : r3.nupvalues, null === r3 || r3 instanceof k.CClosure ? (n3.isvararg = true, n3.nparams = 0) : (n3.isvararg = r3.p.is_vararg, n3.nparams = r3.p.numparams);
                break;
              case 116:
                n3.istailcall = a3 ? a3.callstatus & E.CIST_TAIL : 0;
                break;
              case 110: {
                let e4 = P(t3, a3);
                null === e4 ? (n3.namewhat = h("", true), n3.name = null) : (n3.namewhat = e4.funcname, n3.name = e4.name);
                break;
              }
              case 76:
              case 102:
                break;
              default:
                u3 = 0;
            }
            return u3;
          })(t2, e2, n2, a2 = l2.ttisclosure() ? l2.value : null, u2), L(e2, 102) >= 0 && (k.pushobj2s(t2, l2), d(t2, t2.top <= t2.ci.top, "stack overflow")), w(t2), L(e2, 76) >= 0 && (function(t3, e3) {
            if (null === e3 || e3 instanceof k.CClosure) t3.stack[t3.top] = new k.TValue(o, null), T.api_incr_top(t3);
            else {
              let n3 = e3.p.lineinfo, r3 = U.luaH_new(t3);
              t3.stack[t3.top] = new k.TValue(i, r3), T.api_incr_top(t3);
              let a3 = new k.TValue(s, true);
              for (let t4 = 0; t4 < n3.length; t4++) U.luaH_setint(r3, n3[t4], a3);
            }
          })(t2, a2), r2;
        }, t.exports.lua_getlocal = function(t2, e2, n2) {
          let r2;
          if (w(t2), null === e2) r2 = t2.stack[t2.top - 1].ttisLclosure() ? b.luaF_getlocalname(t2.stack[t2.top - 1].value.p, n2, 0) : null;
          else {
            let a2 = y(t2, e2.i_ci, n2);
            a2 ? (r2 = a2.name, k.pushobj2s(t2, t2.stack[a2.pos]), d(t2, t2.top <= t2.ci.top, "stack overflow")) : r2 = null;
          }
          return w(t2), r2;
        }, t.exports.lua_getstack = function(t2, e2, n2) {
          let r2, a2;
          if (e2 < 0) return 0;
          for (r2 = t2.ci; e2 > 0 && r2 !== t2.base_ci; r2 = r2.previous) e2--;
          return 0 === e2 && r2 !== t2.base_ci ? (a2 = 1, n2.i_ci = r2) : a2 = 0, a2;
        }, t.exports.lua_sethook = function(t2, e2, n2, r2) {
          null !== e2 && 0 !== n2 || (n2 = 0, e2 = null), t2.ci.callstatus & E.CIST_LUA && (t2.oldpc = t2.ci.l_savedpc), t2.hook = e2, t2.basehookcount = r2, t2.hookcount = t2.basehookcount, t2.hookmask = n2;
        }, t.exports.lua_setlocal = function(t2, e2, n2) {
          let r2;
          w(t2);
          let a2 = y(t2, e2.i_ci, n2);
          return a2 ? (r2 = a2.name, k.setobjs2s(t2, a2.pos, t2.top - 1), delete t2.stack[--t2.top]) : r2 = null, w(t2), r2;
        };
      }, function(t, e, n) {
        "use strict";
        const { LUA_MINSTACK: r, LUA_RIDX_GLOBALS: a, LUA_RIDX_MAINTHREAD: u, constant_types: { LUA_NUMTAGS: l, LUA_TNIL: s, LUA_TTABLE: o, LUA_TTHREAD: i }, thread_status: { LUA_OK: c } } = n(1), _ = n(6), f = n(8), p = n(18), L = n(9), h = n(14), d = 2 * r;
        class A {
          constructor() {
            this.func = null, this.funcOff = NaN, this.top = NaN, this.previous = null, this.next = null, this.l_base = NaN, this.l_code = null, this.l_savedpc = NaN, this.c_k = null, this.c_old_errfunc = null, this.c_ctx = null, this.nresults = NaN, this.callstatus = NaN;
          }
        }
        class g {
          constructor(t2) {
            this.id = t2.id_counter++, this.base_ci = new A(), this.top = NaN, this.stack_last = NaN, this.oldpc = NaN, this.l_G = t2, this.stack = null, this.ci = null, this.errorJmp = null, this.nCcalls = 0, this.hook = null, this.hookmask = 0, this.basehookcount = 0, this.allowhook = 1, this.hookcount = this.basehookcount, this.nny = 1, this.status = c, this.errfunc = 0;
          }
        }
        const T = function(t2) {
          t2.ci.next = null;
        }, x = function(t2, e2) {
          t2.stack = new Array(d), t2.top = 0, t2.stack_last = d - 5;
          let n2 = t2.base_ci;
          n2.next = n2.previous = null, n2.callstatus = 0, n2.funcOff = t2.top, n2.func = t2.stack[t2.top], t2.stack[t2.top++] = new _.TValue(s, null), n2.top = t2.top + r, t2.ci = n2;
        }, b = function(t2) {
          t2.ci = t2.base_ci, T(t2), t2.stack = null;
        }, O = function(t2) {
          let e2 = t2.l_G;
          x(t2), (function(t3, e3) {
            let n2 = L.luaH_new(t3);
            e3.l_registry.sethvalue(n2), L.luaH_setint(n2, u, new _.TValue(i, t3)), L.luaH_setint(n2, a, new _.TValue(o, L.luaH_new(t3)));
          })(t2, e2), h.luaT_init(t2), e2.version = p.lua_version(null);
        };
        t.exports.lua_State = g, t.exports.CallInfo = A, t.exports.CIST_OAH = 1, t.exports.CIST_LUA = 2, t.exports.CIST_HOOKED = 4, t.exports.CIST_FRESH = 8, t.exports.CIST_YPCALL = 16, t.exports.CIST_TAIL = 32, t.exports.CIST_HOOKYIELD = 64, t.exports.CIST_LEQ = 128, t.exports.CIST_FIN = 256, t.exports.EXTRA_STACK = 5, t.exports.lua_close = function(t2) {
          !(function(t3) {
            b(t3);
          })(t2 = t2.l_G.mainthread);
        }, t.exports.lua_newstate = function() {
          let t2 = new class {
            constructor() {
              this.id_counter = 1, this.ids = /* @__PURE__ */ new WeakMap(), this.mainthread = null, this.l_registry = new _.TValue(s, null), this.panic = null, this.atnativeerror = null, this.version = null, this.tmname = new Array(h.TMS.TM_N), this.mt = new Array(l);
            }
          }(), e2 = new g(t2);
          return t2.mainthread = e2, f.luaD_rawrunprotected(e2, O, null) !== c && (e2 = null), e2;
        }, t.exports.lua_newthread = function(t2) {
          let e2 = t2.l_G, n2 = new g(e2);
          return t2.stack[t2.top] = new _.TValue(i, n2), p.api_incr_top(t2), n2.hookmask = t2.hookmask, n2.basehookcount = t2.basehookcount, n2.hook = t2.hook, n2.hookcount = n2.basehookcount, x(n2), n2;
        }, t.exports.luaE_extendCI = function(t2) {
          let e2 = new A();
          return t2.ci.next = e2, e2.previous = t2.ci, e2.next = null, t2.ci = e2, e2;
        }, t.exports.luaE_freeCI = T, t.exports.luaE_freethread = function(t2, e2) {
          b(e2);
        };
      }, function(t, e, n) {
        "use strict";
        const { constant_types: { LUA_TNIL: r } } = n(1), a = n(6);
        t.exports.MAXUPVAL = 255, t.exports.Proto = class {
          constructor(t2) {
            this.id = t2.l_G.id_counter++, this.k = [], this.p = [], this.code = [], this.cache = null, this.lineinfo = [], this.upvalues = [], this.numparams = 0, this.is_vararg = false, this.maxstacksize = 0, this.locvars = [], this.linedefined = 0, this.lastlinedefined = 0, this.source = null;
          }
        }, t.exports.luaF_findupval = function(t2, e2) {
          return t2.stack[e2];
        }, t.exports.luaF_close = function(t2, e2) {
          for (let n2 = e2; n2 < t2.top; n2++) {
            let e3 = t2.stack[n2];
            t2.stack[n2] = new a.TValue(e3.type, e3.value);
          }
        }, t.exports.luaF_getlocalname = function(t2, e2, n2) {
          for (let r2 = 0; r2 < t2.locvars.length && t2.locvars[r2].startpc <= n2; r2++) if (n2 < t2.locvars[r2].endpc && 0 == --e2) return t2.locvars[r2].varname.getstr();
          return null;
        }, t.exports.luaF_initupvals = function(t2, e2) {
          for (let t3 = 0; t3 < e2.nupvalues; t3++) e2.upvals[t3] = new a.TValue(r, null);
        }, t.exports.luaF_newLclosure = function(t2, e2) {
          return new a.LClosure(t2, e2);
        };
      }, function(t, e, n) {
        "use strict";
        const { constant_types: { LUA_TTABLE: r, LUA_TUSERDATA: a }, to_luastring: u } = n(1), { lua_assert: l } = n(4), s = n(6), o = n(8), i = n(12), { luaS_bless: c, luaS_new: _ } = n(10), f = n(9), p = n(11), L = n(15), h = ["no value", "nil", "boolean", "userdata", "number", "string", "table", "function", "userdata", "thread", "proto"].map((t2) => u(t2)), d = function(t2) {
          return h[t2 + 1];
        }, A = { TM_INDEX: 0, TM_NEWINDEX: 1, TM_GC: 2, TM_MODE: 3, TM_LEN: 4, TM_EQ: 5, TM_ADD: 6, TM_SUB: 7, TM_MUL: 8, TM_MOD: 9, TM_POW: 10, TM_DIV: 11, TM_IDIV: 12, TM_BAND: 13, TM_BOR: 14, TM_BXOR: 15, TM_SHL: 16, TM_SHR: 17, TM_UNM: 18, TM_BNOT: 19, TM_LT: 20, TM_LE: 21, TM_CONCAT: 22, TM_CALL: 23, TM_N: 24 }, g = u("__name", true), T = function(t2, e2, n2, r2, a2, u2) {
          let l2 = t2.top;
          if (s.pushobj2s(t2, e2), s.pushobj2s(t2, n2), s.pushobj2s(t2, r2), u2 || s.pushobj2s(t2, a2), t2.ci.callstatus & i.CIST_LUA ? o.luaD_call(t2, l2, u2) : o.luaD_callnoyield(t2, l2, u2), u2) {
            let e3 = t2.stack[t2.top - 1];
            delete t2.stack[--t2.top], a2.setfrom(e3);
          }
        }, x = function(t2, e2, n2, r2, a2) {
          let u2 = O(t2, e2, a2);
          return u2.ttisnil() && (u2 = O(t2, n2, a2)), !u2.ttisnil() && (T(t2, u2, e2, n2, r2, 1), true);
        }, b = function(t2, e2, n2) {
          const r2 = f.luaH_getstr(t2, n2);
          return l(e2 <= A.TM_EQ), r2.ttisnil() ? (t2.flags |= 1 << e2, null) : r2;
        }, O = function(t2, e2, n2) {
          let u2;
          switch (e2.ttnov()) {
            case r:
            case a:
              u2 = e2.value.metatable;
              break;
            default:
              u2 = t2.l_G.mt[e2.ttnov()];
          }
          return u2 ? f.luaH_getstr(u2, t2.l_G.tmname[n2]) : s.luaO_nilobject;
        };
        t.exports.fasttm = function(t2, e2, n2) {
          return null === e2 ? null : e2.flags & 1 << n2 ? null : b(e2, n2, t2.l_G.tmname[n2]);
        }, t.exports.TMS = A, t.exports.luaT_callTM = T, t.exports.luaT_callbinTM = x, t.exports.luaT_trybinTM = function(t2, e2, n2, r2, a2) {
          if (!x(t2, e2, n2, r2, a2)) switch (a2) {
            case A.TM_CONCAT:
              return p.luaG_concaterror(t2, e2, n2);
            case A.TM_BAND:
            case A.TM_BOR:
            case A.TM_BXOR:
            case A.TM_SHL:
            case A.TM_SHR:
            case A.TM_BNOT: {
              let r3 = L.tonumber(e2), a3 = L.tonumber(n2);
              return false !== r3 && false !== a3 ? p.luaG_tointerror(t2, e2, n2) : p.luaG_opinterror(t2, e2, n2, u("perform bitwise operation on", true));
            }
            default:
              return p.luaG_opinterror(t2, e2, n2, u("perform arithmetic on", true));
          }
        }, t.exports.luaT_callorderTM = function(t2, e2, n2, r2) {
          let a2 = new s.TValue();
          return x(t2, e2, n2, a2, r2) ? !a2.l_isfalse() : null;
        }, t.exports.luaT_gettm = b, t.exports.luaT_gettmbyobj = O, t.exports.luaT_init = function(t2) {
          t2.l_G.tmname[A.TM_INDEX] = new _(t2, u("__index", true)), t2.l_G.tmname[A.TM_NEWINDEX] = new _(t2, u("__newindex", true)), t2.l_G.tmname[A.TM_GC] = new _(t2, u("__gc", true)), t2.l_G.tmname[A.TM_MODE] = new _(t2, u("__mode", true)), t2.l_G.tmname[A.TM_LEN] = new _(t2, u("__len", true)), t2.l_G.tmname[A.TM_EQ] = new _(t2, u("__eq", true)), t2.l_G.tmname[A.TM_ADD] = new _(t2, u("__add", true)), t2.l_G.tmname[A.TM_SUB] = new _(t2, u("__sub", true)), t2.l_G.tmname[A.TM_MUL] = new _(t2, u("__mul", true)), t2.l_G.tmname[A.TM_MOD] = new _(t2, u("__mod", true)), t2.l_G.tmname[A.TM_POW] = new _(t2, u("__pow", true)), t2.l_G.tmname[A.TM_DIV] = new _(t2, u("__div", true)), t2.l_G.tmname[A.TM_IDIV] = new _(t2, u("__idiv", true)), t2.l_G.tmname[A.TM_BAND] = new _(t2, u("__band", true)), t2.l_G.tmname[A.TM_BOR] = new _(t2, u("__bor", true)), t2.l_G.tmname[A.TM_BXOR] = new _(t2, u("__bxor", true)), t2.l_G.tmname[A.TM_SHL] = new _(t2, u("__shl", true)), t2.l_G.tmname[A.TM_SHR] = new _(t2, u("__shr", true)), t2.l_G.tmname[A.TM_UNM] = new _(t2, u("__unm", true)), t2.l_G.tmname[A.TM_BNOT] = new _(t2, u("__bnot", true)), t2.l_G.tmname[A.TM_LT] = new _(t2, u("__lt", true)), t2.l_G.tmname[A.TM_LE] = new _(t2, u("__le", true)), t2.l_G.tmname[A.TM_CONCAT] = new _(t2, u("__concat", true)), t2.l_G.tmname[A.TM_CALL] = new _(t2, u("__call", true));
        }, t.exports.luaT_objtypename = function(t2, e2) {
          let n2;
          if (e2.ttistable() && null !== (n2 = e2.value.metatable) || e2.ttisfulluserdata() && null !== (n2 = e2.value.metatable)) {
            let e3 = f.luaH_getstr(n2, c(t2, g));
            if (e3.ttisstring()) return e3.svalue();
          }
          return d(e2.ttnov());
        }, t.exports.ttypename = d;
      }, function(t, e, n) {
        "use strict";
        const { LUA_MASKLINE: r, LUA_MASKCOUNT: a, LUA_MULTRET: u, constant_types: { LUA_TBOOLEAN: l, LUA_TLCF: s, LUA_TLIGHTUSERDATA: o, LUA_TLNGSTR: i, LUA_TNIL: c, LUA_TNUMBER: _, LUA_TNUMFLT: f, LUA_TNUMINT: p, LUA_TSHRSTR: L, LUA_TTABLE: h, LUA_TUSERDATA: d }, to_luastring: A } = n(1), { INDEXK: g, ISK: T, LFIELDS_PER_FLUSH: x, OpCodesI: { OP_ADD: b, OP_BAND: O, OP_BNOT: k, OP_BOR: v, OP_BXOR: E, OP_CALL: U, OP_CLOSURE: m, OP_CONCAT: N, OP_DIV: R, OP_EQ: S, OP_EXTRAARG: w, OP_FORLOOP: I, OP_FORPREP: y, OP_GETTABLE: M, OP_GETTABUP: P, OP_GETUPVAL: C, OP_IDIV: D, OP_JMP: V, OP_LE: B, OP_LEN: G, OP_LOADBOOL: K, OP_LOADK: F, OP_LOADKX: j, OP_LOADNIL: H, OP_LT: X, OP_MOD: z, OP_MOVE: Y, OP_MUL: J, OP_NEWTABLE: Z, OP_NOT: q, OP_POW: W, OP_RETURN: Q, OP_SELF: $, OP_SETLIST: tt, OP_SETTABLE: et, OP_SETTABUP: nt, OP_SETUPVAL: rt, OP_SHL: at, OP_SHR: ut, OP_SUB: lt, OP_TAILCALL: st, OP_TEST: ot, OP_TESTSET: it, OP_TFORCALL: ct, OP_TFORLOOP: _t, OP_UNM: ft, OP_VARARG: pt } } = n(16), { LUA_MAXINTEGER: Lt, LUA_MININTEGER: ht, lua_numbertointeger: dt } = n(3), { lua_assert: At, luai_nummod: gt } = n(4), Tt = n(6), xt = n(13), bt = n(12), { luaS_bless: Ot, luaS_eqlngstr: kt, luaS_hashlongstr: vt } = n(10), Et = n(8), Ut = n(14), mt = n(9), Nt = n(11), Rt = function(t2, e2, n2) {
          return e2 + n2.A;
        }, St = function(t2, e2, n2) {
          return e2 + n2.B;
        }, wt = function(t2, e2, n2, r2) {
          return T(r2.B) ? n2[g(r2.B)] : t2.stack[e2 + r2.B];
        }, It = function(t2, e2, n2, r2) {
          return T(r2.C) ? n2[g(r2.C)] : t2.stack[e2 + r2.C];
        }, yt = function(t2, e2, n2, r2) {
          let a2 = n2.A;
          0 !== a2 && xt.luaF_close(t2, e2.l_base + a2 - 1), e2.l_savedpc += n2.sBx + r2;
        }, Mt = function(t2, e2) {
          yt(t2, e2, e2.l_code[e2.l_savedpc], 1);
        }, Pt = function(t2, e2, n2) {
          if (e2.ttisnumber() && n2.ttisnumber()) return Ft(e2, n2) ? 1 : 0;
          if (e2.ttisstring() && n2.ttisstring()) return Ht(e2.tsvalue(), n2.tsvalue()) < 0 ? 1 : 0;
          {
            let r2 = Ut.luaT_callorderTM(t2, e2, n2, Ut.TMS.TM_LT);
            return null === r2 && Nt.luaG_ordererror(t2, e2, n2), r2 ? 1 : 0;
          }
        }, Ct = function(t2, e2, n2) {
          let r2;
          return e2.ttisnumber() && n2.ttisnumber() ? jt(e2, n2) ? 1 : 0 : e2.ttisstring() && n2.ttisstring() ? Ht(e2.tsvalue(), n2.tsvalue()) <= 0 ? 1 : 0 : null !== (r2 = Ut.luaT_callorderTM(t2, e2, n2, Ut.TMS.TM_LE)) ? r2 ? 1 : 0 : (t2.ci.callstatus |= bt.CIST_LEQ, r2 = Ut.luaT_callorderTM(t2, n2, e2, Ut.TMS.TM_LT), t2.ci.callstatus ^= bt.CIST_LEQ, null === r2 && Nt.luaG_ordererror(t2, e2, n2), r2 ? 0 : 1);
        }, Dt = function(t2, e2, n2) {
          if (e2.ttype() !== n2.ttype()) return e2.ttnov() !== n2.ttnov() || e2.ttnov() !== _ ? 0 : e2.value === n2.value ? 1 : 0;
          let r2;
          switch (e2.ttype()) {
            case c:
              return 1;
            case l:
              return e2.value == n2.value ? 1 : 0;
            case o:
            case p:
            case f:
            case s:
              return e2.value === n2.value ? 1 : 0;
            case L:
            case i:
              return kt(e2.tsvalue(), n2.tsvalue()) ? 1 : 0;
            case d:
            case h:
              if (e2.value === n2.value) return 1;
              if (null === t2) return 0;
              null === (r2 = Ut.fasttm(t2, e2.value.metatable, Ut.TMS.TM_EQ)) && (r2 = Ut.fasttm(t2, n2.value.metatable, Ut.TMS.TM_EQ));
              break;
            default:
              return e2.value === n2.value ? 1 : 0;
          }
          if (null === r2) return 0;
          let a2 = new Tt.TValue();
          return Ut.luaT_callTM(t2, r2, e2, n2, a2, 1), a2.l_isfalse() ? 0 : 1;
        }, Vt = function(t2, e2) {
          let n2 = false, r2 = Bt(t2, e2 < 0 ? 2 : 1);
          if (false === r2) {
            let a2 = Kt(t2);
            if (false === a2) return false;
            0 < a2 ? (r2 = Lt, e2 < 0 && (n2 = true)) : (r2 = ht, e2 >= 0 && (n2 = true));
          }
          return { stopnow: n2, ilimit: r2 };
        }, Bt = function(t2, e2) {
          if (t2.ttisfloat()) {
            let n2 = t2.value, r2 = Math.floor(n2);
            if (n2 !== r2) {
              if (0 === e2) return false;
              e2 > 1 && (r2 += 1);
            }
            return dt(r2);
          }
          if (t2.ttisinteger()) return t2.value;
          if ($t(t2)) {
            let n2 = new Tt.TValue();
            if (Tt.luaO_str2num(t2.svalue(), n2) === t2.vslen() + 1) return Bt(n2, e2);
          }
          return false;
        }, Gt = function(t2) {
          return t2.ttisinteger() ? t2.value : Bt(t2, 0);
        }, Kt = function(t2) {
          if (t2.ttnov() === _) return t2.value;
          if ($t(t2)) {
            let e2 = new Tt.TValue();
            if (Tt.luaO_str2num(t2.svalue(), e2) === t2.vslen() + 1) return e2.value;
          }
          return false;
        }, Ft = function(t2, e2) {
          return t2.value < e2.value;
        }, jt = function(t2, e2) {
          return t2.value <= e2.value;
        }, Ht = function(t2, e2) {
          let n2 = vt(t2), r2 = vt(e2);
          return n2 === r2 ? 0 : n2 < r2 ? -1 : 1;
        }, Xt = function(t2, e2, n2) {
          let r2;
          switch (n2.ttype()) {
            case h: {
              let a2 = n2.value;
              if (null !== (r2 = Ut.fasttm(t2, a2.metatable, Ut.TMS.TM_LEN))) break;
              return void e2.setivalue(mt.luaH_getn(a2));
            }
            case L:
            case i:
              return void e2.setivalue(n2.vslen());
            default:
              (r2 = Ut.luaT_gettmbyobj(t2, n2, Ut.TMS.TM_LEN)).ttisnil() && Nt.luaG_typeerror(t2, n2, A("get length of", true));
          }
          Ut.luaT_callTM(t2, r2, n2, n2, e2, 1);
        }, zt = Math.imul || function(t2, e2) {
          let n2 = 65535 & t2, r2 = 65535 & e2;
          return n2 * r2 + ((t2 >>> 16 & 65535) * r2 + n2 * (e2 >>> 16 & 65535) << 16 >>> 0) | 0;
        }, Yt = function(t2, e2, n2) {
          return 0 === n2 && Nt.luaG_runerror(t2, A("attempt to divide by zero")), 0 | Math.floor(e2 / n2);
        }, Jt = function(t2, e2, n2) {
          return 0 === n2 && Nt.luaG_runerror(t2, A("attempt to perform 'n%%0'")), e2 - Math.floor(e2 / n2) * n2 | 0;
        }, Zt = function(t2, e2) {
          return e2 < 0 ? e2 <= -32 ? 0 : t2 >>> -e2 : e2 >= 32 ? 0 : t2 << e2;
        }, qt = function(t2, e2, n2, r2) {
          let a2 = t2.cache;
          if (null !== a2) {
            let u2 = t2.upvalues, l2 = u2.length;
            for (let t3 = 0; t3 < l2; t3++) {
              let l3 = u2[t3].instack ? n2[r2 + u2[t3].idx] : e2[u2[t3].idx];
              if (a2.upvals[t3] !== l3) return null;
            }
          }
          return a2;
        }, Wt = function(t2, e2, n2, r2, a2) {
          let u2 = e2.upvalues.length, l2 = e2.upvalues, s2 = new Tt.LClosure(t2, u2);
          s2.p = e2, t2.stack[a2].setclLvalue(s2);
          for (let e3 = 0; e3 < u2; e3++) l2[e3].instack ? s2.upvals[e3] = xt.luaF_findupval(t2, r2 + l2[e3].idx) : s2.upvals[e3] = n2[l2[e3].idx];
          e2.cache = s2;
        }, Qt = function(t2) {
          return t2.ttisnumber();
        }, $t = function(t2) {
          return t2.ttisstring();
        }, te = function(t2, e2) {
          let n2 = t2.stack[e2];
          return !!n2.ttisstring() || !!Qt(n2) && (Tt.luaO_tostring(t2, n2), true);
        }, ee = function(t2) {
          return t2.ttisstring() && 0 === t2.vslen();
        }, ne = function(t2, e2, n2, r2) {
          let a2 = 0;
          do {
            let u2 = t2.stack[e2 - n2], l2 = u2.vslen(), s2 = u2.svalue();
            r2.set(s2, a2), a2 += l2;
          } while (--n2 > 0);
        }, re = function(t2, e2) {
          At(e2 >= 2);
          do {
            let n2 = t2.top, r2 = 2;
            if ((t2.stack[n2 - 2].ttisstring() || Qt(t2.stack[n2 - 2])) && te(t2, n2 - 1)) if (ee(t2.stack[n2 - 1])) te(t2, n2 - 2);
            else if (ee(t2.stack[n2 - 2])) Tt.setobjs2s(t2, n2 - 2, n2 - 1);
            else {
              let a2 = t2.stack[n2 - 1].vslen();
              for (r2 = 1; r2 < e2 && te(t2, n2 - r2 - 1); r2++) {
                a2 += t2.stack[n2 - r2 - 1].vslen();
              }
              let u2 = new Uint8Array(a2);
              ne(t2, n2, r2, u2);
              let l2 = Ot(t2, u2);
              Tt.setsvalue2s(t2, n2 - r2, l2);
            }
            else Ut.luaT_trybinTM(t2, t2.stack[n2 - 2], t2.stack[n2 - 1], t2.stack[n2 - 2], Ut.TMS.TM_CONCAT);
            for (e2 -= r2 - 1; t2.top > n2 - (r2 - 1); ) delete t2.stack[--t2.top];
          } while (e2 > 1);
        }, ae = function(t2, e2, n2, r2) {
          for (let a2 = 0; a2 < 2e3; a2++) {
            let a3;
            if (e2.ttistable()) {
              let u2 = mt.luaH_get(t2, e2.value, n2);
              if (!u2.ttisnil()) return void Tt.setobj2s(t2, r2, u2);
              if (null === (a3 = Ut.fasttm(t2, e2.value.metatable, Ut.TMS.TM_INDEX))) return void t2.stack[r2].setnilvalue();
            } else (a3 = Ut.luaT_gettmbyobj(t2, e2, Ut.TMS.TM_INDEX)).ttisnil() && Nt.luaG_typeerror(t2, e2, A("index", true));
            if (a3.ttisfunction()) return void Ut.luaT_callTM(t2, a3, e2, n2, t2.stack[r2], 1);
            e2 = a3;
          }
          Nt.luaG_runerror(t2, A("'__index' chain too long; possible loop", true));
        }, ue = function(t2, e2, n2, r2) {
          for (let a2 = 0; a2 < 2e3; a2++) {
            let a3;
            if (e2.ttistable()) {
              let u2 = e2.value;
              if (!mt.luaH_get(t2, u2, n2).ttisnil() || null === (a3 = Ut.fasttm(t2, u2.metatable, Ut.TMS.TM_NEWINDEX))) return mt.luaH_setfrom(t2, u2, n2, r2), void mt.invalidateTMcache(u2);
            } else (a3 = Ut.luaT_gettmbyobj(t2, e2, Ut.TMS.TM_NEWINDEX)).ttisnil() && Nt.luaG_typeerror(t2, e2, A("index", true));
            if (a3.ttisfunction()) return void Ut.luaT_callTM(t2, a3, e2, n2, r2, 0);
            e2 = a3;
          }
          Nt.luaG_runerror(t2, A("'__newindex' chain too long; possible loop", true));
        };
        t.exports.cvt2str = Qt, t.exports.cvt2num = $t, t.exports.luaV_gettable = ae, t.exports.luaV_concat = re, t.exports.luaV_div = Yt, t.exports.luaV_equalobj = Dt, t.exports.luaV_execute = function(t2) {
          let e2 = t2.ci;
          e2.callstatus |= bt.CIST_FRESH;
          t: for (; ; ) {
            At(e2 === t2.ci);
            let n2 = e2.func.value, l2 = n2.p.k, s2 = e2.l_base, o2 = e2.l_code[e2.l_savedpc++];
            t2.hookmask & (r | a) && Nt.luaG_traceexec(t2);
            let i2 = Rt(0, s2, o2);
            switch (o2.opcode) {
              case Y:
                Tt.setobjs2s(t2, i2, St(0, s2, o2));
                break;
              case F: {
                let e3 = l2[o2.Bx];
                Tt.setobj2s(t2, i2, e3);
                break;
              }
              case j: {
                At(e2.l_code[e2.l_savedpc].opcode === w);
                let n3 = l2[e2.l_code[e2.l_savedpc++].Ax];
                Tt.setobj2s(t2, i2, n3);
                break;
              }
              case K:
                t2.stack[i2].setbvalue(0 !== o2.B), 0 !== o2.C && e2.l_savedpc++;
                break;
              case H:
                for (let e3 = 0; e3 <= o2.B; e3++) t2.stack[i2 + e3].setnilvalue();
                break;
              case C: {
                let e3 = o2.B;
                Tt.setobj2s(t2, i2, n2.upvals[e3]);
                break;
              }
              case P: {
                let e3 = n2.upvals[o2.B], r2 = It(t2, s2, l2, o2);
                ae(t2, e3, r2, i2);
                break;
              }
              case M: {
                let e3 = t2.stack[St(0, s2, o2)], n3 = It(t2, s2, l2, o2);
                ae(t2, e3, n3, i2);
                break;
              }
              case nt: {
                let e3 = n2.upvals[o2.A], r2 = wt(t2, s2, l2, o2), a2 = It(t2, s2, l2, o2);
                ue(t2, e3, r2, a2);
                break;
              }
              case rt:
                n2.upvals[o2.B].setfrom(t2.stack[i2]);
                break;
              case et: {
                let e3 = t2.stack[i2], n3 = wt(t2, s2, l2, o2), r2 = It(t2, s2, l2, o2);
                ue(t2, e3, n3, r2);
                break;
              }
              case Z:
                t2.stack[i2].sethvalue(mt.luaH_new(t2));
                break;
              case $: {
                let e3 = St(0, s2, o2), n3 = It(t2, s2, l2, o2);
                Tt.setobjs2s(t2, i2 + 1, e3), ae(t2, t2.stack[e3], n3, i2);
                break;
              }
              case b: {
                let e3, n3, r2 = wt(t2, s2, l2, o2), a2 = It(t2, s2, l2, o2);
                r2.ttisinteger() && a2.ttisinteger() ? t2.stack[i2].setivalue(r2.value + a2.value | 0) : false !== (e3 = Kt(r2)) && false !== (n3 = Kt(a2)) ? t2.stack[i2].setfltvalue(e3 + n3) : Ut.luaT_trybinTM(t2, r2, a2, t2.stack[i2], Ut.TMS.TM_ADD);
                break;
              }
              case lt: {
                let e3, n3, r2 = wt(t2, s2, l2, o2), a2 = It(t2, s2, l2, o2);
                r2.ttisinteger() && a2.ttisinteger() ? t2.stack[i2].setivalue(r2.value - a2.value | 0) : false !== (e3 = Kt(r2)) && false !== (n3 = Kt(a2)) ? t2.stack[i2].setfltvalue(e3 - n3) : Ut.luaT_trybinTM(t2, r2, a2, t2.stack[i2], Ut.TMS.TM_SUB);
                break;
              }
              case J: {
                let e3, n3, r2 = wt(t2, s2, l2, o2), a2 = It(t2, s2, l2, o2);
                r2.ttisinteger() && a2.ttisinteger() ? t2.stack[i2].setivalue(zt(r2.value, a2.value)) : false !== (e3 = Kt(r2)) && false !== (n3 = Kt(a2)) ? t2.stack[i2].setfltvalue(e3 * n3) : Ut.luaT_trybinTM(t2, r2, a2, t2.stack[i2], Ut.TMS.TM_MUL);
                break;
              }
              case z: {
                let e3, n3, r2 = wt(t2, s2, l2, o2), a2 = It(t2, s2, l2, o2);
                r2.ttisinteger() && a2.ttisinteger() ? t2.stack[i2].setivalue(Jt(t2, r2.value, a2.value)) : false !== (e3 = Kt(r2)) && false !== (n3 = Kt(a2)) ? t2.stack[i2].setfltvalue(gt(t2, e3, n3)) : Ut.luaT_trybinTM(t2, r2, a2, t2.stack[i2], Ut.TMS.TM_MOD);
                break;
              }
              case W: {
                let e3, n3, r2 = wt(t2, s2, l2, o2), a2 = It(t2, s2, l2, o2);
                false !== (e3 = Kt(r2)) && false !== (n3 = Kt(a2)) ? t2.stack[i2].setfltvalue(Math.pow(e3, n3)) : Ut.luaT_trybinTM(t2, r2, a2, t2.stack[i2], Ut.TMS.TM_POW);
                break;
              }
              case R: {
                let e3, n3, r2 = wt(t2, s2, l2, o2), a2 = It(t2, s2, l2, o2);
                false !== (e3 = Kt(r2)) && false !== (n3 = Kt(a2)) ? t2.stack[i2].setfltvalue(e3 / n3) : Ut.luaT_trybinTM(t2, r2, a2, t2.stack[i2], Ut.TMS.TM_DIV);
                break;
              }
              case D: {
                let e3, n3, r2 = wt(t2, s2, l2, o2), a2 = It(t2, s2, l2, o2);
                r2.ttisinteger() && a2.ttisinteger() ? t2.stack[i2].setivalue(Yt(t2, r2.value, a2.value)) : false !== (e3 = Kt(r2)) && false !== (n3 = Kt(a2)) ? t2.stack[i2].setfltvalue(Math.floor(e3 / n3)) : Ut.luaT_trybinTM(t2, r2, a2, t2.stack[i2], Ut.TMS.TM_IDIV);
                break;
              }
              case O: {
                let e3, n3, r2 = wt(t2, s2, l2, o2), a2 = It(t2, s2, l2, o2);
                false !== (e3 = Gt(r2)) && false !== (n3 = Gt(a2)) ? t2.stack[i2].setivalue(e3 & n3) : Ut.luaT_trybinTM(t2, r2, a2, t2.stack[i2], Ut.TMS.TM_BAND);
                break;
              }
              case v: {
                let e3, n3, r2 = wt(t2, s2, l2, o2), a2 = It(t2, s2, l2, o2);
                false !== (e3 = Gt(r2)) && false !== (n3 = Gt(a2)) ? t2.stack[i2].setivalue(e3 | n3) : Ut.luaT_trybinTM(t2, r2, a2, t2.stack[i2], Ut.TMS.TM_BOR);
                break;
              }
              case E: {
                let e3, n3, r2 = wt(t2, s2, l2, o2), a2 = It(t2, s2, l2, o2);
                false !== (e3 = Gt(r2)) && false !== (n3 = Gt(a2)) ? t2.stack[i2].setivalue(e3 ^ n3) : Ut.luaT_trybinTM(t2, r2, a2, t2.stack[i2], Ut.TMS.TM_BXOR);
                break;
              }
              case at: {
                let e3, n3, r2 = wt(t2, s2, l2, o2), a2 = It(t2, s2, l2, o2);
                false !== (e3 = Gt(r2)) && false !== (n3 = Gt(a2)) ? t2.stack[i2].setivalue(Zt(e3, n3)) : Ut.luaT_trybinTM(t2, r2, a2, t2.stack[i2], Ut.TMS.TM_SHL);
                break;
              }
              case ut: {
                let e3, n3, r2 = wt(t2, s2, l2, o2), a2 = It(t2, s2, l2, o2);
                false !== (e3 = Gt(r2)) && false !== (n3 = Gt(a2)) ? t2.stack[i2].setivalue(Zt(e3, -n3)) : Ut.luaT_trybinTM(t2, r2, a2, t2.stack[i2], Ut.TMS.TM_SHR);
                break;
              }
              case ft: {
                let e3, n3 = t2.stack[St(0, s2, o2)];
                n3.ttisinteger() ? t2.stack[i2].setivalue(0 | -n3.value) : false !== (e3 = Kt(n3)) ? t2.stack[i2].setfltvalue(-e3) : Ut.luaT_trybinTM(t2, n3, n3, t2.stack[i2], Ut.TMS.TM_UNM);
                break;
              }
              case k: {
                let e3 = t2.stack[St(0, s2, o2)];
                e3.ttisinteger() ? t2.stack[i2].setivalue(~e3.value) : Ut.luaT_trybinTM(t2, e3, e3, t2.stack[i2], Ut.TMS.TM_BNOT);
                break;
              }
              case q: {
                let e3 = t2.stack[St(0, s2, o2)];
                t2.stack[i2].setbvalue(e3.l_isfalse());
                break;
              }
              case G:
                Xt(t2, t2.stack[i2], t2.stack[St(0, s2, o2)]);
                break;
              case N: {
                let n3 = o2.B, r2 = o2.C;
                t2.top = s2 + r2 + 1, re(t2, r2 - n3 + 1);
                let a2 = s2 + n3;
                Tt.setobjs2s(t2, i2, a2), Et.adjust_top(t2, e2.top);
                break;
              }
              case V:
                yt(t2, e2, o2, 0);
                break;
              case S:
                Dt(t2, wt(t2, s2, l2, o2), It(t2, s2, l2, o2)) !== o2.A ? e2.l_savedpc++ : Mt(t2, e2);
                break;
              case X:
                Pt(t2, wt(t2, s2, l2, o2), It(t2, s2, l2, o2)) !== o2.A ? e2.l_savedpc++ : Mt(t2, e2);
                break;
              case B:
                Ct(t2, wt(t2, s2, l2, o2), It(t2, s2, l2, o2)) !== o2.A ? e2.l_savedpc++ : Mt(t2, e2);
                break;
              case ot:
                (o2.C ? t2.stack[i2].l_isfalse() : !t2.stack[i2].l_isfalse()) ? e2.l_savedpc++ : Mt(t2, e2);
                break;
              case it: {
                let n3 = St(0, s2, o2), r2 = t2.stack[n3];
                (o2.C ? r2.l_isfalse() : !r2.l_isfalse()) ? e2.l_savedpc++ : (Tt.setobjs2s(t2, i2, n3), Mt(t2, e2));
                break;
              }
              case U: {
                let n3 = o2.B, r2 = o2.C - 1;
                if (0 !== n3 && Et.adjust_top(t2, i2 + n3), !Et.luaD_precall(t2, i2, r2)) {
                  e2 = t2.ci;
                  continue t;
                }
                r2 >= 0 && Et.adjust_top(t2, e2.top);
                break;
              }
              case st: {
                let r2 = o2.B;
                if (0 !== r2 && Et.adjust_top(t2, i2 + r2), !Et.luaD_precall(t2, i2, u)) {
                  let r3 = t2.ci, a2 = r3.previous, u2 = r3.func, l3 = r3.funcOff, s3 = a2.funcOff, o3 = r3.l_base + u2.value.p.numparams;
                  n2.p.p.length > 0 && xt.luaF_close(t2, a2.l_base);
                  for (let e3 = 0; l3 + e3 < o3; e3++) Tt.setobjs2s(t2, s3 + e3, l3 + e3);
                  a2.l_base = s3 + (r3.l_base - l3), a2.top = s3 + (t2.top - l3), Et.adjust_top(t2, a2.top), a2.l_code = r3.l_code, a2.l_savedpc = r3.l_savedpc, a2.callstatus |= bt.CIST_TAIL, a2.next = null, e2 = t2.ci = a2, At(t2.top === a2.l_base + t2.stack[s3].value.p.maxstacksize);
                  continue t;
                }
                break;
              }
              case Q: {
                n2.p.p.length > 0 && xt.luaF_close(t2, s2);
                let r2 = Et.luaD_poscall(t2, e2, i2, 0 !== o2.B ? o2.B - 1 : t2.top - i2);
                if (e2.callstatus & bt.CIST_FRESH) return;
                e2 = t2.ci, r2 && Et.adjust_top(t2, e2.top), At(e2.callstatus & bt.CIST_LUA), At(e2.l_code[e2.l_savedpc - 1].opcode === U);
                continue t;
              }
              case I:
                if (t2.stack[i2].ttisinteger()) {
                  let n3 = t2.stack[i2 + 2].value, r2 = t2.stack[i2].value + n3 | 0, a2 = t2.stack[i2 + 1].value;
                  (0 < n3 ? r2 <= a2 : a2 <= r2) && (e2.l_savedpc += o2.sBx, t2.stack[i2].chgivalue(r2), t2.stack[i2 + 3].setivalue(r2));
                } else {
                  let n3 = t2.stack[i2 + 2].value, r2 = t2.stack[i2].value + n3, a2 = t2.stack[i2 + 1].value;
                  (0 < n3 ? r2 <= a2 : a2 <= r2) && (e2.l_savedpc += o2.sBx, t2.stack[i2].chgfltvalue(r2), t2.stack[i2 + 3].setfltvalue(r2));
                }
                break;
              case y: {
                let n3, r2 = t2.stack[i2], a2 = t2.stack[i2 + 1], u2 = t2.stack[i2 + 2];
                if (r2.ttisinteger() && u2.ttisinteger() && (n3 = Vt(a2, u2.value))) {
                  let t3 = n3.stopnow ? 0 : r2.value;
                  a2.value = n3.ilimit, r2.value = t3 - u2.value | 0;
                } else {
                  let e3, n4, l3;
                  false === (e3 = Kt(a2)) && Nt.luaG_runerror(t2, A("'for' limit must be a number", true)), t2.stack[i2 + 1].setfltvalue(e3), false === (n4 = Kt(u2)) && Nt.luaG_runerror(t2, A("'for' step must be a number", true)), t2.stack[i2 + 2].setfltvalue(n4), false === (l3 = Kt(r2)) && Nt.luaG_runerror(t2, A("'for' initial value must be a number", true)), t2.stack[i2].setfltvalue(l3 - n4);
                }
                e2.l_savedpc += o2.sBx;
                break;
              }
              case ct: {
                let n3 = i2 + 3;
                Tt.setobjs2s(t2, n3 + 2, i2 + 2), Tt.setobjs2s(t2, n3 + 1, i2 + 1), Tt.setobjs2s(t2, n3, i2), Et.adjust_top(t2, n3 + 3), Et.luaD_call(t2, n3, o2.C), Et.adjust_top(t2, e2.top), o2 = e2.l_code[e2.l_savedpc++], i2 = Rt(0, s2, o2), At(o2.opcode === _t);
              }
              case _t:
                t2.stack[i2 + 1].ttisnil() || (Tt.setobjs2s(t2, i2, i2 + 1), e2.l_savedpc += o2.sBx);
                break;
              case tt: {
                let n3 = o2.B, r2 = o2.C;
                0 === n3 && (n3 = t2.top - i2 - 1), 0 === r2 && (At(e2.l_code[e2.l_savedpc].opcode === w), r2 = e2.l_code[e2.l_savedpc++].Ax);
                let a2 = t2.stack[i2].value, u2 = (r2 - 1) * x + n3;
                for (; n3 > 0; n3--) mt.luaH_setint(a2, u2--, t2.stack[i2 + n3]);
                Et.adjust_top(t2, e2.top);
                break;
              }
              case m: {
                let e3 = n2.p.p[o2.Bx], r2 = qt(e3, n2.upvals, t2.stack, s2);
                null === r2 ? Wt(t2, e3, n2.upvals, s2, i2) : t2.stack[i2].setclLvalue(r2);
                break;
              }
              case pt: {
                let r2, a2 = o2.B - 1, u2 = s2 - e2.funcOff - n2.p.numparams - 1;
                for (u2 < 0 && (u2 = 0), a2 < 0 && (a2 = u2, Et.luaD_checkstack(t2, u2), Et.adjust_top(t2, i2 + u2)), r2 = 0; r2 < a2 && r2 < u2; r2++) Tt.setobjs2s(t2, i2 + r2, s2 - u2 + r2);
                for (; r2 < a2; r2++) t2.stack[i2 + r2].setnilvalue();
                break;
              }
              case w:
                throw Error("invalid opcode");
            }
          }
        }, t.exports.luaV_finishOp = function(t2) {
          let e2 = t2.ci, n2 = e2.l_base, r2 = e2.l_code[e2.l_savedpc - 1], a2 = r2.opcode;
          switch (a2) {
            case b:
            case lt:
            case J:
            case R:
            case D:
            case O:
            case v:
            case E:
            case at:
            case ut:
            case z:
            case W:
            case ft:
            case k:
            case G:
            case P:
            case M:
            case $:
              Tt.setobjs2s(t2, n2 + r2.A, t2.top - 1), delete t2.stack[--t2.top];
              break;
            case B:
            case X:
            case S: {
              let n3 = !t2.stack[t2.top - 1].l_isfalse();
              delete t2.stack[--t2.top], e2.callstatus & bt.CIST_LEQ && (At(a2 === B), e2.callstatus ^= bt.CIST_LEQ, n3 = !n3), At(e2.l_code[e2.l_savedpc].opcode === V), n3 !== !!r2.A && e2.l_savedpc++;
              break;
            }
            case N: {
              let a3 = t2.top - 1, u2 = a3 - 1 - (n2 + r2.B);
              Tt.setobjs2s(t2, a3 - 2, a3), u2 > 1 && (t2.top = a3 - 1, re(t2, u2)), Tt.setobjs2s(t2, e2.l_base + r2.A, t2.top - 1), Et.adjust_top(t2, e2.top);
              break;
            }
            case ct:
              At(e2.l_code[e2.l_savedpc].opcode === _t), Et.adjust_top(t2, e2.top);
              break;
            case U:
              r2.C - 1 >= 0 && Et.adjust_top(t2, e2.top);
          }
        }, t.exports.luaV_imul = zt, t.exports.luaV_lessequal = Ct, t.exports.luaV_lessthan = Pt, t.exports.luaV_mod = Jt, t.exports.luaV_objlen = Xt, t.exports.luaV_rawequalobj = function(t2, e2) {
          return Dt(null, t2, e2);
        }, t.exports.luaV_shiftl = Zt, t.exports.luaV_tointeger = Bt, t.exports.settable = ue, t.exports.tointeger = Gt, t.exports.tonumber = Kt;
      }, function(t, e, n) {
        "use strict";
        const r = [96, 113, 65, 84, 80, 80, 92, 108, 60, 16, 60, 84, 108, 124, 124, 124, 124, 124, 124, 124, 124, 124, 124, 124, 124, 96, 96, 96, 96, 104, 34, 188, 188, 188, 132, 228, 84, 84, 16, 98, 98, 4, 98, 20, 81, 80, 23], a = function(t2, e2) {
          return ~(-1 << t2) << e2;
        }, u = function(t2, e2) {
          return ~a(t2, e2);
        }, l = function(t2, e2, n2, r2) {
          return t2.code = t2.code & u(r2, n2) | e2 << n2 & a(r2, n2), o(t2);
        }, s = function(t2, e2) {
          return l(t2, e2, 14, 18);
        }, o = function(t2) {
          if ("number" == typeof t2) return { code: t2, opcode: t2 >> 0 & a(6, 0), A: t2 >> 6 & a(8, 0), B: t2 >> 23 & a(9, 0), C: t2 >> 14 & a(9, 0), Bx: t2 >> 14 & a(18, 0), Ax: t2 >> 6 & a(26, 0), sBx: (t2 >> 14 & a(18, 0)) - 131071 };
          {
            let e2 = t2.code;
            return t2.opcode = e2 >> 0 & a(6, 0), t2.A = e2 >> 6 & a(8, 0), t2.B = e2 >> 23 & a(9, 0), t2.C = e2 >> 14 & a(9, 0), t2.Bx = e2 >> 14 & a(18, 0), t2.Ax = e2 >> 6 & a(26, 0), t2.sBx = (e2 >> 14 & a(18, 0)) - 131071, t2;
          }
        };
        t.exports.BITRK = 256, t.exports.CREATE_ABC = function(t2, e2, n2, r2) {
          return o(t2 << 0 | e2 << 6 | n2 << 23 | r2 << 14);
        }, t.exports.CREATE_ABx = function(t2, e2, n2) {
          return o(t2 << 0 | e2 << 6 | n2 << 14);
        }, t.exports.CREATE_Ax = function(t2, e2) {
          return o(t2 << 0 | e2 << 6);
        }, t.exports.GET_OPCODE = function(t2) {
          return t2.opcode;
        }, t.exports.GETARG_A = function(t2) {
          return t2.A;
        }, t.exports.GETARG_B = function(t2) {
          return t2.B;
        }, t.exports.GETARG_C = function(t2) {
          return t2.C;
        }, t.exports.GETARG_Bx = function(t2) {
          return t2.Bx;
        }, t.exports.GETARG_Ax = function(t2) {
          return t2.Ax;
        }, t.exports.GETARG_sBx = function(t2) {
          return t2.sBx;
        }, t.exports.INDEXK = function(t2) {
          return -257 & t2;
        }, t.exports.ISK = function(t2) {
          return 256 & t2;
        }, t.exports.LFIELDS_PER_FLUSH = 50, t.exports.MAXARG_A = 255, t.exports.MAXARG_Ax = 67108863, t.exports.MAXARG_B = 511, t.exports.MAXARG_Bx = 262143, t.exports.MAXARG_C = 511, t.exports.MAXARG_sBx = 131071, t.exports.MAXINDEXRK = 255, t.exports.NO_REG = 255, t.exports.OpArgK = 3, t.exports.OpArgN = 0, t.exports.OpArgR = 2, t.exports.OpArgU = 1, t.exports.OpCodes = ["MOVE", "LOADK", "LOADKX", "LOADBOOL", "LOADNIL", "GETUPVAL", "GETTABUP", "GETTABLE", "SETTABUP", "SETUPVAL", "SETTABLE", "NEWTABLE", "SELF", "ADD", "SUB", "MUL", "MOD", "POW", "DIV", "IDIV", "BAND", "BOR", "BXOR", "SHL", "SHR", "UNM", "BNOT", "NOT", "LEN", "CONCAT", "JMP", "EQ", "LT", "LE", "TEST", "TESTSET", "CALL", "TAILCALL", "RETURN", "FORLOOP", "FORPREP", "TFORCALL", "TFORLOOP", "SETLIST", "CLOSURE", "VARARG", "EXTRAARG"], t.exports.OpCodesI = { OP_MOVE: 0, OP_LOADK: 1, OP_LOADKX: 2, OP_LOADBOOL: 3, OP_LOADNIL: 4, OP_GETUPVAL: 5, OP_GETTABUP: 6, OP_GETTABLE: 7, OP_SETTABUP: 8, OP_SETUPVAL: 9, OP_SETTABLE: 10, OP_NEWTABLE: 11, OP_SELF: 12, OP_ADD: 13, OP_SUB: 14, OP_MUL: 15, OP_MOD: 16, OP_POW: 17, OP_DIV: 18, OP_IDIV: 19, OP_BAND: 20, OP_BOR: 21, OP_BXOR: 22, OP_SHL: 23, OP_SHR: 24, OP_UNM: 25, OP_BNOT: 26, OP_NOT: 27, OP_LEN: 28, OP_CONCAT: 29, OP_JMP: 30, OP_EQ: 31, OP_LT: 32, OP_LE: 33, OP_TEST: 34, OP_TESTSET: 35, OP_CALL: 36, OP_TAILCALL: 37, OP_RETURN: 38, OP_FORLOOP: 39, OP_FORPREP: 40, OP_TFORCALL: 41, OP_TFORLOOP: 42, OP_SETLIST: 43, OP_CLOSURE: 44, OP_VARARG: 45, OP_EXTRAARG: 46 }, t.exports.POS_A = 6, t.exports.POS_Ax = 6, t.exports.POS_B = 23, t.exports.POS_Bx = 14, t.exports.POS_C = 14, t.exports.POS_OP = 0, t.exports.RKASK = function(t2) {
          return 256 | t2;
        }, t.exports.SETARG_A = function(t2, e2) {
          return l(t2, e2, 6, 8);
        }, t.exports.SETARG_Ax = function(t2, e2) {
          return l(t2, e2, 6, 26);
        }, t.exports.SETARG_B = function(t2, e2) {
          return l(t2, e2, 23, 9);
        }, t.exports.SETARG_Bx = s, t.exports.SETARG_C = function(t2, e2) {
          return l(t2, e2, 14, 9);
        }, t.exports.SETARG_sBx = function(t2, e2) {
          return s(t2, e2 + 131071);
        }, t.exports.SET_OPCODE = function(t2, e2) {
          return t2.code = t2.code & u(6, 0) | e2 << 0 & a(6, 0), o(t2);
        }, t.exports.SIZE_A = 8, t.exports.SIZE_Ax = 26, t.exports.SIZE_B = 9, t.exports.SIZE_Bx = 18, t.exports.SIZE_C = 9, t.exports.SIZE_OP = 6, t.exports.fullins = o, t.exports.getBMode = function(t2) {
          return r[t2] >> 4 & 3;
        }, t.exports.getCMode = function(t2) {
          return r[t2] >> 2 & 3;
        }, t.exports.getOpMode = function(t2) {
          return 3 & r[t2];
        }, t.exports.iABC = 0, t.exports.iABx = 1, t.exports.iAsBx = 2, t.exports.iAx = 3, t.exports.testAMode = function(t2) {
          return 64 & r[t2];
        }, t.exports.testTMode = function(t2) {
          return 128 & r[t2];
        };
      }, function(t, e, n) {
        "use strict";
        const { LUA_VERSION_MAJOR: r, LUA_VERSION_MINOR: a } = n(2), u = "_" + r + "_" + a;
        t.exports.LUA_VERSUFFIX = u, t.exports.lua_assert = function(t2) {
        }, t.exports.luaopen_base = n(24).luaopen_base;
        t.exports.LUA_COLIBNAME = "coroutine", t.exports.luaopen_coroutine = n(25).luaopen_coroutine;
        t.exports.LUA_TABLIBNAME = "table", t.exports.luaopen_table = n(26).luaopen_table;
        t.exports.LUA_OSLIBNAME = "os", t.exports.luaopen_os = n(27).luaopen_os;
        t.exports.LUA_STRLIBNAME = "string", t.exports.luaopen_string = n(28).luaopen_string;
        t.exports.LUA_UTF8LIBNAME = "utf8", t.exports.luaopen_utf8 = n(29).luaopen_utf8;
        t.exports.LUA_BITLIBNAME = "bit32";
        t.exports.LUA_MATHLIBNAME = "math", t.exports.luaopen_math = n(30).luaopen_math;
        t.exports.LUA_DBLIBNAME = "debug", t.exports.luaopen_debug = n(31).luaopen_debug;
        t.exports.LUA_LOADLIBNAME = "package", t.exports.luaopen_package = n(32).luaopen_package;
        t.exports.LUA_FENGARILIBNAME = "fengari", t.exports.luaopen_fengari = n(33).luaopen_fengari;
        const l = n(39);
        t.exports.luaL_openlibs = l.luaL_openlibs;
      }, function(t, e, n) {
        "use strict";
        const { LUA_MULTRET: r, LUA_OPBNOT: a, LUA_OPEQ: u, LUA_OPLE: l, LUA_OPLT: s, LUA_OPUNM: o, LUA_REGISTRYINDEX: i, LUA_RIDX_GLOBALS: c, LUA_VERSION_NUM: _, constant_types: { LUA_NUMTAGS: f, LUA_TBOOLEAN: p, LUA_TCCL: L, LUA_TFUNCTION: h, LUA_TLCF: d, LUA_TLCL: A, LUA_TLIGHTUSERDATA: g, LUA_TLNGSTR: T, LUA_TNIL: x, LUA_TNONE: b, LUA_TNUMFLT: O, LUA_TNUMINT: k, LUA_TSHRSTR: v, LUA_TTABLE: E, LUA_TTHREAD: U, LUA_TUSERDATA: m }, thread_status: { LUA_OK: N }, from_userstring: R, to_luastring: S } = n(1), { api_check: w } = n(4), I = n(11), y = n(8), { luaU_dump: M } = n(37), P = n(13), C = n(6), D = n(12), { luaS_bless: V, luaS_new: B, luaS_newliteral: G } = n(10), K = n(14), { LUAI_MAXSTACK: F } = n(3), j = n(15), H = n(9), { ZIO: X } = n(19), z = C.TValue, Y = C.CClosure, J = function(t2) {
          t2.top++, w(t2, t2.top <= t2.ci.top, "stack overflow");
        }, Z = function(t2, e2) {
          w(t2, e2 < t2.top - t2.ci.funcOff, "not enough elements in the stack");
        }, q = function(t2) {
          if (!t2) throw TypeError("invalid argument");
        }, W = function(t2) {
          q("number" == typeof t2 && (0 | t2) === t2);
        }, Q = function(t2) {
          return t2 !== C.luaO_nilobject;
        }, $ = function(t2, e2) {
          let n2 = t2.ci;
          if (e2 > 0) {
            let r2 = n2.funcOff + e2;
            return w(t2, e2 <= n2.top - (n2.funcOff + 1), "unacceptable index"), r2 >= t2.top ? C.luaO_nilobject : t2.stack[r2];
          }
          return e2 > i ? (w(t2, 0 !== e2 && -e2 <= t2.top, "invalid index"), t2.stack[t2.top + e2]) : e2 === i ? t2.l_G.l_registry : (w(t2, (e2 = i - e2) <= P.MAXUPVAL + 1, "upvalue index too large"), n2.func.ttislcf() ? C.luaO_nilobject : e2 <= n2.func.value.nupvalues ? n2.func.value.upvalue[e2 - 1] : C.luaO_nilobject);
        }, tt = function(t2, e2) {
          let n2 = t2.ci;
          if (e2 > 0) {
            let r2 = n2.funcOff + e2;
            return w(t2, e2 <= n2.top - (n2.funcOff + 1), "unacceptable index"), r2 >= t2.top ? null : r2;
          }
          if (e2 > i) return w(t2, 0 !== e2 && -e2 <= t2.top, "invalid index"), t2.top + e2;
          throw Error("attempt to use pseudo-index");
        }, et = function(t2, e2) {
          let n2, r2 = t2.ci.funcOff;
          e2 >= 0 ? (w(t2, e2 <= t2.stack_last - (r2 + 1), "new top too large"), n2 = r2 + 1 + e2) : (w(t2, -(e2 + 1) <= t2.top - (r2 + 1), "invalid new top"), n2 = t2.top + e2 + 1), y.adjust_top(t2, n2);
        }, nt = function(t2, e2) {
          et(t2, -e2 - 1);
        }, rt = function(t2, e2, n2) {
          for (; e2 < n2; e2++, n2--) {
            let r2 = t2.stack[e2], a2 = new z(r2.type, r2.value);
            C.setobjs2s(t2, e2, n2), C.setobj2s(t2, n2, a2);
          }
        }, at = function(t2, e2, n2) {
          let r2 = t2.top - 1, a2 = tt(t2, e2), u2 = t2.stack[a2];
          w(t2, Q(u2) && e2 > i, "index not in the stack"), w(t2, (n2 >= 0 ? n2 : -n2) <= r2 - a2 + 1, "invalid 'n'");
          let l2 = n2 >= 0 ? r2 - n2 : a2 - n2 - 1;
          rt(t2, a2, l2), rt(t2, l2 + 1, t2.top - 1), rt(t2, a2, t2.top - 1);
        }, ut = function(t2, e2, n2) {
          let r2 = $(t2, e2);
          $(t2, n2).setfrom(r2);
        }, lt = function(t2, e2, n2) {
          if (q("function" == typeof e2), W(n2), 0 === n2) t2.stack[t2.top] = new z(d, e2);
          else {
            Z(t2, n2), w(t2, n2 <= P.MAXUPVAL, "upvalue index too large");
            let r2 = new Y(t2, e2, n2);
            for (let e3 = 0; e3 < n2; e3++) r2.upvalue[e3].setfrom(t2.stack[t2.top - n2 + e3]);
            for (let e3 = 1; e3 < n2; e3++) delete t2.stack[--t2.top];
            n2 > 0 && --t2.top, t2.stack[t2.top].setclCvalue(r2);
          }
          J(t2);
        }, st = lt, ot = function(t2, e2) {
          lt(t2, e2, 0);
        }, it = ot, ct = function(t2, e2, n2) {
          let r2 = B(t2, R(n2));
          Z(t2, 1), C.pushsvalue2s(t2, r2), w(t2, t2.top <= t2.ci.top, "stack overflow"), j.settable(t2, e2, t2.stack[t2.top - 1], t2.stack[t2.top - 2]), delete t2.stack[--t2.top], delete t2.stack[--t2.top];
        }, _t = function(t2, e2) {
          ct(t2, H.luaH_getint(t2.l_G.l_registry.value, c), e2);
        }, ft = function(t2, e2, n2) {
          let r2 = B(t2, R(n2));
          return C.pushsvalue2s(t2, r2), w(t2, t2.top <= t2.ci.top, "stack overflow"), j.luaV_gettable(t2, e2, t2.stack[t2.top - 1], t2.top - 1), t2.stack[t2.top - 1].ttnov();
        }, pt = function(t2, e2, n2) {
          let r2 = $(t2, e2);
          return W(n2), w(t2, r2.ttistable(), "table expected"), C.pushobj2s(t2, H.luaH_getint(r2.value, n2)), w(t2, t2.top <= t2.ci.top, "stack overflow"), t2.stack[t2.top - 1].ttnov();
        }, Lt = function(t2, e2, n2) {
          let r2 = new C.TValue(E, H.luaH_new(t2));
          t2.stack[t2.top] = r2, J(t2);
        }, ht = function(t2, e2, n2) {
          switch (W(n2), e2.ttype()) {
            case L: {
              let t3 = e2.value;
              return 1 <= n2 && n2 <= t3.nupvalues ? { name: S("", true), val: t3.upvalue[n2 - 1] } : null;
            }
            case A: {
              let t3 = e2.value, r2 = t3.p;
              if (!(1 <= n2 && n2 <= r2.upvalues.length)) return null;
              let a2 = r2.upvalues[n2 - 1].name;
              return { name: a2 ? a2.getstr() : S("(*no name)", true), val: t3.upvals[n2 - 1] };
            }
            default:
              return null;
          }
        }, dt = function(t2, e2) {
          let n2 = $(t2, e2);
          if (!n2.ttisstring()) {
            if (!j.cvt2str(n2)) return null;
            C.luaO_tostring(t2, n2);
          }
          return n2.svalue();
        }, At = dt, gt = function(t2, e2) {
          return j.tointeger($(t2, e2));
        }, Tt = function(t2, e2) {
          return j.tonumber($(t2, e2));
        }, xt = /* @__PURE__ */ new WeakMap(), bt = function(t2, e2) {
          y.luaD_callnoyield(t2, e2.funcOff, e2.nresults);
        }, Ot = function(t2, e2) {
          let n2 = $(t2, e2);
          return Q(n2) ? n2.ttnov() : b;
        }, kt = S("?"), vt = function(t2, e2, n2) {
          w(t2, n2 === r || t2.ci.top - t2.top >= n2 - e2, "results from function overflow current stack size");
        }, Et = function(t2, e2, n2, a2, u2) {
          w(t2, null === u2 || !(t2.ci.callstatus & D.CIST_LUA), "cannot use continuations inside hooks"), Z(t2, e2 + 1), w(t2, t2.status === N, "cannot do calls on non-normal thread"), vt(t2, e2, n2);
          let l2 = t2.top - (e2 + 1);
          null !== u2 && 0 === t2.nny ? (t2.ci.c_k = u2, t2.ci.c_ctx = a2, y.luaD_call(t2, l2, n2)) : y.luaD_callnoyield(t2, l2, n2), n2 === r && t2.ci.top < t2.top && (t2.ci.top = t2.top);
        }, Ut = function(t2, e2, n2, a2, u2, l2) {
          let s2, o2;
          w(t2, null === l2 || !(t2.ci.callstatus & D.CIST_LUA), "cannot use continuations inside hooks"), Z(t2, e2 + 1), w(t2, t2.status === N, "cannot do calls on non-normal thread"), vt(t2, e2, n2), o2 = 0 === a2 ? 0 : tt(t2, a2);
          let i2 = t2.top - (e2 + 1);
          if (null === l2 || t2.nny > 0) {
            let e3 = { funcOff: i2, nresults: n2 };
            s2 = y.luaD_pcall(t2, bt, e3, i2, o2);
          } else {
            let e3 = t2.ci;
            e3.c_k = l2, e3.c_ctx = u2, e3.extra = i2, e3.c_old_errfunc = t2.errfunc, t2.errfunc = o2, e3.callstatus &= ~D.CIST_OAH | t2.allowhook, e3.callstatus |= D.CIST_YPCALL, y.luaD_call(t2, i2, n2), e3.callstatus &= ~D.CIST_YPCALL, t2.errfunc = e3.c_old_errfunc, s2 = N;
          }
          return n2 === r && t2.ci.top < t2.top && (t2.ci.top = t2.top), s2;
        }, mt = function(t2, e2, n2) {
          let r2 = $(t2, e2);
          w(t2, r2.ttisLclosure(), "Lua function expected");
          let a2 = r2.value;
          return W(n2), w(t2, 1 <= n2 && n2 <= a2.p.upvalues.length, "invalid upvalue index"), { f: a2, i: n2 - 1 };
        };
        t.exports.api_incr_top = J, t.exports.api_checknelems = Z, t.exports.lua_absindex = function(t2, e2) {
          return e2 > 0 || e2 <= i ? e2 : t2.top - t2.ci.funcOff + e2;
        }, t.exports.lua_arith = function(t2, e2) {
          e2 !== o && e2 !== a ? Z(t2, 2) : (Z(t2, 1), C.pushobj2s(t2, t2.stack[t2.top - 1]), w(t2, t2.top <= t2.ci.top, "stack overflow")), C.luaO_arith(t2, e2, t2.stack[t2.top - 2], t2.stack[t2.top - 1], t2.stack[t2.top - 2]), delete t2.stack[--t2.top];
        }, t.exports.lua_atpanic = function(t2, e2) {
          let n2 = t2.l_G.panic;
          return t2.l_G.panic = e2, n2;
        }, t.exports.lua_atnativeerror = function(t2, e2) {
          let n2 = t2.l_G.atnativeerror;
          return t2.l_G.atnativeerror = e2, n2;
        }, t.exports.lua_call = function(t2, e2, n2) {
          Et(t2, e2, n2, 0, null);
        }, t.exports.lua_callk = Et, t.exports.lua_checkstack = function(t2, e2) {
          let n2, r2 = t2.ci;
          w(t2, e2 >= 0, "negative 'n'"), t2.stack_last - t2.top > e2 ? n2 = true : t2.top + D.EXTRA_STACK > F - e2 ? n2 = false : (y.luaD_growstack(t2, e2), n2 = true);
          return n2 && r2.top < t2.top + e2 && (r2.top = t2.top + e2), n2;
        }, t.exports.lua_compare = function(t2, e2, n2, r2) {
          let a2 = $(t2, e2), o2 = $(t2, n2), i2 = 0;
          if (Q(a2) && Q(o2)) switch (r2) {
            case u:
              i2 = j.luaV_equalobj(t2, a2, o2);
              break;
            case s:
              i2 = j.luaV_lessthan(t2, a2, o2);
              break;
            case l:
              i2 = j.luaV_lessequal(t2, a2, o2);
              break;
            default:
              w(t2, false, "invalid option");
          }
          return i2;
        }, t.exports.lua_concat = function(t2, e2) {
          Z(t2, e2), e2 >= 2 ? j.luaV_concat(t2, e2) : 0 === e2 && (C.pushsvalue2s(t2, V(t2, S("", true))), w(t2, t2.top <= t2.ci.top, "stack overflow"));
        }, t.exports.lua_copy = ut, t.exports.lua_createtable = Lt, t.exports.lua_dump = function(t2, e2, n2, r2) {
          Z(t2, 1);
          let a2 = t2.stack[t2.top - 1];
          return a2.ttisLclosure() ? M(t2, a2.value.p, e2, n2, r2) : 1;
        }, t.exports.lua_error = function(t2) {
          Z(t2, 1), I.luaG_errormsg(t2);
        }, t.exports.lua_gc = function() {
        }, t.exports.lua_getallocf = function() {
          return console.warn("lua_getallocf is not available"), 0;
        }, t.exports.lua_getextraspace = function() {
          return console.warn("lua_getextraspace is not available"), 0;
        }, t.exports.lua_getfield = function(t2, e2, n2) {
          return ft(t2, $(t2, e2), n2);
        }, t.exports.lua_getglobal = function(t2, e2) {
          return ft(t2, H.luaH_getint(t2.l_G.l_registry.value, c), e2);
        }, t.exports.lua_geti = function(t2, e2, n2) {
          let r2 = $(t2, e2);
          return W(n2), t2.stack[t2.top] = new z(k, n2), J(t2), j.luaV_gettable(t2, r2, t2.stack[t2.top - 1], t2.top - 1), t2.stack[t2.top - 1].ttnov();
        }, t.exports.lua_getmetatable = function(t2, e2) {
          let n2, r2 = $(t2, e2), a2 = false;
          switch (r2.ttnov()) {
            case E:
            case m:
              n2 = r2.value.metatable;
              break;
            default:
              n2 = t2.l_G.mt[r2.ttnov()];
          }
          return null !== n2 && void 0 !== n2 && (t2.stack[t2.top] = new z(E, n2), J(t2), a2 = true), a2;
        }, t.exports.lua_gettable = function(t2, e2) {
          let n2 = $(t2, e2);
          return j.luaV_gettable(t2, n2, t2.stack[t2.top - 1], t2.top - 1), t2.stack[t2.top - 1].ttnov();
        }, t.exports.lua_gettop = function(t2) {
          return t2.top - (t2.ci.funcOff + 1);
        }, t.exports.lua_getupvalue = function(t2, e2, n2) {
          let r2 = ht(0, $(t2, e2), n2);
          if (r2) {
            let e3 = r2.name, n3 = r2.val;
            return C.pushobj2s(t2, n3), w(t2, t2.top <= t2.ci.top, "stack overflow"), e3;
          }
          return null;
        }, t.exports.lua_getuservalue = function(t2, e2) {
          let n2 = $(t2, e2);
          w(t2, n2.ttisfulluserdata(), "full userdata expected");
          let r2 = n2.value.uservalue;
          return t2.stack[t2.top] = new z(r2.type, r2.value), J(t2), t2.stack[t2.top - 1].ttnov();
        }, t.exports.lua_insert = function(t2, e2) {
          at(t2, e2, 1);
        }, t.exports.lua_isboolean = function(t2, e2) {
          return Ot(t2, e2) === p;
        }, t.exports.lua_iscfunction = function(t2, e2) {
          let n2 = $(t2, e2);
          return n2.ttislcf(n2) || n2.ttisCclosure();
        }, t.exports.lua_isfunction = function(t2, e2) {
          return Ot(t2, e2) === h;
        }, t.exports.lua_isinteger = function(t2, e2) {
          return $(t2, e2).ttisinteger();
        }, t.exports.lua_islightuserdata = function(t2, e2) {
          return Ot(t2, e2) === g;
        }, t.exports.lua_isnil = function(t2, e2) {
          return Ot(t2, e2) === x;
        }, t.exports.lua_isnone = function(t2, e2) {
          return Ot(t2, e2) === b;
        }, t.exports.lua_isnoneornil = function(t2, e2) {
          return Ot(t2, e2) <= 0;
        }, t.exports.lua_isnumber = function(t2, e2) {
          return false !== j.tonumber($(t2, e2));
        }, t.exports.lua_isproxy = function(t2, e2) {
          let n2 = xt.get(t2);
          return !!n2 && (null === e2 || e2.l_G === n2);
        }, t.exports.lua_isstring = function(t2, e2) {
          let n2 = $(t2, e2);
          return n2.ttisstring() || j.cvt2str(n2);
        }, t.exports.lua_istable = function(t2, e2) {
          return $(t2, e2).ttistable();
        }, t.exports.lua_isthread = function(t2, e2) {
          return Ot(t2, e2) === U;
        }, t.exports.lua_isuserdata = function(t2, e2) {
          let n2 = $(t2, e2);
          return n2.ttisfulluserdata(n2) || n2.ttislightuserdata();
        }, t.exports.lua_len = function(t2, e2) {
          let n2 = $(t2, e2), r2 = new z();
          j.luaV_objlen(t2, r2, n2), t2.stack[t2.top] = r2, J(t2);
        }, t.exports.lua_load = function(t2, e2, n2, r2, a2) {
          r2 = r2 ? R(r2) : kt, null !== a2 && (a2 = R(a2));
          let u2 = new X(t2, e2, n2), l2 = y.luaD_protectedparser(t2, u2, r2, a2);
          if (l2 === N) {
            let e3 = t2.stack[t2.top - 1].value;
            if (e3.nupvalues >= 1) {
              let n3 = H.luaH_getint(t2.l_G.l_registry.value, c);
              e3.upvals[0].setfrom(n3);
            }
          }
          return l2;
        }, t.exports.lua_newtable = function(t2) {
          Lt(t2);
        }, t.exports.lua_newuserdata = function(t2, e2) {
          let n2 = (function(t3, e3) {
            return new C.Udata(t3, e3);
          })(t2, e2);
          return t2.stack[t2.top] = new C.TValue(m, n2), J(t2), n2.data;
        }, t.exports.lua_next = function(t2, e2) {
          let n2 = $(t2, e2);
          return w(t2, n2.ttistable(), "table expected"), t2.stack[t2.top] = new z(), H.luaH_next(t2, n2.value, t2.top - 1) ? (J(t2), 1) : (delete t2.stack[t2.top], delete t2.stack[--t2.top], 0);
        }, t.exports.lua_pcall = function(t2, e2, n2, r2) {
          return Ut(t2, e2, n2, r2, 0, null);
        }, t.exports.lua_pcallk = Ut, t.exports.lua_pop = nt, t.exports.lua_pushboolean = function(t2, e2) {
          t2.stack[t2.top] = new z(p, !!e2), J(t2);
        }, t.exports.lua_pushcclosure = lt, t.exports.lua_pushcfunction = ot, t.exports.lua_pushfstring = function(t2, e2, ...n2) {
          return e2 = R(e2), C.luaO_pushvfstring(t2, e2, n2);
        }, t.exports.lua_pushglobaltable = function(t2) {
          pt(t2, i, c);
        }, t.exports.lua_pushinteger = function(t2, e2) {
          W(e2), t2.stack[t2.top] = new z(k, e2), J(t2);
        }, t.exports.lua_pushjsclosure = st, t.exports.lua_pushjsfunction = it, t.exports.lua_pushlightuserdata = function(t2, e2) {
          t2.stack[t2.top] = new z(g, e2), J(t2);
        }, t.exports.lua_pushliteral = function(t2, e2) {
          if (void 0 === e2 || null === e2) t2.stack[t2.top] = new z(x, null), t2.top++;
          else {
            q("string" == typeof e2);
            let n2 = G(t2, e2);
            C.pushsvalue2s(t2, n2), e2 = n2.getstr();
          }
          return w(t2, t2.top <= t2.ci.top, "stack overflow"), e2;
        }, t.exports.lua_pushlstring = function(t2, e2, n2) {
          let r2;
          return W(n2), 0 === n2 ? (e2 = S("", true), r2 = V(t2, e2)) : (e2 = R(e2), w(t2, e2.length >= n2, "invalid length to lua_pushlstring"), r2 = B(t2, e2.subarray(0, n2))), C.pushsvalue2s(t2, r2), w(t2, t2.top <= t2.ci.top, "stack overflow"), r2.value;
        }, t.exports.lua_pushnil = function(t2) {
          t2.stack[t2.top] = new z(x, null), J(t2);
        }, t.exports.lua_pushnumber = function(t2, e2) {
          q("number" == typeof e2), t2.stack[t2.top] = new z(O, e2), J(t2);
        }, t.exports.lua_pushstring = function(t2, e2) {
          if (void 0 === e2 || null === e2) t2.stack[t2.top] = new z(x, null), t2.top++;
          else {
            let n2 = B(t2, R(e2));
            C.pushsvalue2s(t2, n2), e2 = n2.getstr();
          }
          return w(t2, t2.top <= t2.ci.top, "stack overflow"), e2;
        }, t.exports.lua_pushthread = function(t2) {
          return t2.stack[t2.top] = new z(U, t2), J(t2), t2.l_G.mainthread === t2;
        }, t.exports.lua_pushvalue = function(t2, e2) {
          C.pushobj2s(t2, $(t2, e2)), w(t2, t2.top <= t2.ci.top, "stack overflow");
        }, t.exports.lua_pushvfstring = function(t2, e2, n2) {
          return e2 = R(e2), C.luaO_pushvfstring(t2, e2, n2);
        }, t.exports.lua_rawequal = function(t2, e2, n2) {
          let r2 = $(t2, e2), a2 = $(t2, n2);
          return Q(r2) && Q(a2) ? j.luaV_equalobj(null, r2, a2) : 0;
        }, t.exports.lua_rawget = function(t2, e2) {
          let n2 = $(t2, e2);
          return w(t2, n2.ttistable(n2), "table expected"), C.setobj2s(t2, t2.top - 1, H.luaH_get(t2, n2.value, t2.stack[t2.top - 1])), t2.stack[t2.top - 1].ttnov();
        }, t.exports.lua_rawgeti = pt, t.exports.lua_rawgetp = function(t2, e2, n2) {
          let r2 = $(t2, e2);
          w(t2, r2.ttistable(), "table expected");
          let a2 = new z(g, n2);
          return C.pushobj2s(t2, H.luaH_get(t2, r2.value, a2)), w(t2, t2.top <= t2.ci.top, "stack overflow"), t2.stack[t2.top - 1].ttnov();
        }, t.exports.lua_rawlen = function(t2, e2) {
          let n2 = $(t2, e2);
          switch (n2.ttype()) {
            case v:
            case T:
              return n2.vslen();
            case m:
              return n2.value.len;
            case E:
              return H.luaH_getn(n2.value);
            default:
              return 0;
          }
        }, t.exports.lua_rawset = function(t2, e2) {
          Z(t2, 2);
          let n2 = $(t2, e2);
          w(t2, n2.ttistable(), "table expected");
          let r2 = t2.stack[t2.top - 2], a2 = t2.stack[t2.top - 1];
          H.luaH_setfrom(t2, n2.value, r2, a2), H.invalidateTMcache(n2.value), delete t2.stack[--t2.top], delete t2.stack[--t2.top];
        }, t.exports.lua_rawseti = function(t2, e2, n2) {
          W(n2), Z(t2, 1);
          let r2 = $(t2, e2);
          w(t2, r2.ttistable(), "table expected"), H.luaH_setint(r2.value, n2, t2.stack[t2.top - 1]), delete t2.stack[--t2.top];
        }, t.exports.lua_rawsetp = function(t2, e2, n2) {
          Z(t2, 1);
          let r2 = $(t2, e2);
          w(t2, r2.ttistable(), "table expected");
          let a2 = new z(g, n2), u2 = t2.stack[t2.top - 1];
          H.luaH_setfrom(t2, r2.value, a2, u2), delete t2.stack[--t2.top];
        }, t.exports.lua_register = function(t2, e2, n2) {
          ot(t2, n2), _t(t2, e2);
        }, t.exports.lua_remove = function(t2, e2) {
          at(t2, e2, -1), nt(t2, 1);
        }, t.exports.lua_replace = function(t2, e2) {
          ut(t2, -1, e2), nt(t2, 1);
        }, t.exports.lua_rotate = at, t.exports.lua_setallocf = function() {
          return console.warn("lua_setallocf is not available"), 0;
        }, t.exports.lua_setfield = function(t2, e2, n2) {
          ct(t2, $(t2, e2), n2);
        }, t.exports.lua_setglobal = _t, t.exports.lua_seti = function(t2, e2, n2) {
          W(n2), Z(t2, 1);
          let r2 = $(t2, e2);
          t2.stack[t2.top] = new z(k, n2), J(t2), j.settable(t2, r2, t2.stack[t2.top - 1], t2.stack[t2.top - 2]), delete t2.stack[--t2.top], delete t2.stack[--t2.top];
        }, t.exports.lua_setmetatable = function(t2, e2) {
          let n2;
          Z(t2, 1);
          let r2 = $(t2, e2);
          switch (t2.stack[t2.top - 1].ttisnil() ? n2 = null : (w(t2, t2.stack[t2.top - 1].ttistable(), "table expected"), n2 = t2.stack[t2.top - 1].value), r2.ttnov()) {
            case m:
            case E:
              r2.value.metatable = n2;
              break;
            default:
              t2.l_G.mt[r2.ttnov()] = n2;
          }
          return delete t2.stack[--t2.top], true;
        }, t.exports.lua_settable = function(t2, e2) {
          Z(t2, 2);
          let n2 = $(t2, e2);
          j.settable(t2, n2, t2.stack[t2.top - 2], t2.stack[t2.top - 1]), delete t2.stack[--t2.top], delete t2.stack[--t2.top];
        }, t.exports.lua_settop = et, t.exports.lua_setupvalue = function(t2, e2, n2) {
          let r2 = $(t2, e2);
          Z(t2, 1);
          let a2 = ht(0, r2, n2);
          if (a2) {
            let e3 = a2.name;
            return a2.val.setfrom(t2.stack[t2.top - 1]), delete t2.stack[--t2.top], e3;
          }
          return null;
        }, t.exports.lua_setuservalue = function(t2, e2) {
          Z(t2, 1);
          let n2 = $(t2, e2);
          w(t2, n2.ttisfulluserdata(), "full userdata expected"), n2.value.uservalue.setfrom(t2.stack[t2.top - 1]), delete t2.stack[--t2.top];
        }, t.exports.lua_status = function(t2) {
          return t2.status;
        }, t.exports.lua_stringtonumber = function(t2, e2) {
          let n2 = new z(), r2 = C.luaO_str2num(e2, n2);
          return 0 !== r2 && (t2.stack[t2.top] = n2, J(t2)), r2;
        }, t.exports.lua_toboolean = function(t2, e2) {
          return !$(t2, e2).l_isfalse();
        }, t.exports.lua_tocfunction = function(t2, e2) {
          let n2 = $(t2, e2);
          return n2.ttislcf() || n2.ttisCclosure() ? n2.value : null;
        }, t.exports.lua_todataview = function(t2, e2) {
          let n2 = dt(t2, e2);
          return new DataView(n2.buffer, n2.byteOffset, n2.byteLength);
        }, t.exports.lua_tointeger = function(t2, e2) {
          let n2 = gt(t2, e2);
          return false === n2 ? 0 : n2;
        }, t.exports.lua_tointegerx = gt, t.exports.lua_tojsstring = function(t2, e2) {
          let n2 = $(t2, e2);
          if (!n2.ttisstring()) {
            if (!j.cvt2str(n2)) return null;
            C.luaO_tostring(t2, n2);
          }
          return n2.jsstring();
        }, t.exports.lua_tolstring = dt, t.exports.lua_tonumber = function(t2, e2) {
          let n2 = Tt(t2, e2);
          return false === n2 ? 0 : n2;
        }, t.exports.lua_tonumberx = Tt, t.exports.lua_topointer = function(t2, e2) {
          let n2 = $(t2, e2);
          switch (n2.ttype()) {
            case E:
            case A:
            case L:
            case d:
            case U:
            case m:
            case g:
              return n2.value;
            default:
              return null;
          }
        }, t.exports.lua_toproxy = function(t2, e2) {
          let n2 = $(t2, e2);
          return (function(t3, e3, n3) {
            let r2 = function(r3) {
              w(r3, r3 instanceof D.lua_State && t3 === r3.l_G, "must be from same global state"), r3.stack[r3.top] = new z(e3, n3), J(r3);
            };
            return xt.set(r2, t3), r2;
          })(t2.l_G, n2.type, n2.value);
        }, t.exports.lua_tostring = At, t.exports.lua_tothread = function(t2, e2) {
          let n2 = $(t2, e2);
          return n2.ttisthread() ? n2.value : null;
        }, t.exports.lua_touserdata = function(t2, e2) {
          let n2 = $(t2, e2);
          switch (n2.ttnov()) {
            case m:
              return n2.value.data;
            case g:
              return n2.value;
            default:
              return null;
          }
        }, t.exports.lua_type = Ot, t.exports.lua_typename = function(t2, e2) {
          return w(t2, b <= e2 && e2 < f, "invalid tag"), K.ttypename(e2);
        }, t.exports.lua_upvalueid = function(t2, e2, n2) {
          let r2 = $(t2, e2);
          switch (r2.ttype()) {
            case A: {
              let r3 = mt(t2, e2, n2);
              return r3.f.upvals[r3.i];
            }
            case L: {
              let e3 = r2.value;
              return w(t2, (0 | n2) === n2 && n2 > 0 && n2 <= e3.nupvalues, "invalid upvalue index"), e3.upvalue[n2 - 1];
            }
            default:
              return w(t2, false, "closure expected"), null;
          }
        }, t.exports.lua_upvaluejoin = function(t2, e2, n2, r2, a2) {
          let u2 = mt(t2, e2, n2), l2 = mt(t2, r2, a2), s2 = l2.f.upvals[l2.i];
          u2.f.upvals[u2.i] = s2;
        }, t.exports.lua_version = function(t2) {
          return null === t2 ? _ : t2.l_G.version;
        }, t.exports.lua_xmove = function(t2, e2, n2) {
          if (t2 !== e2) {
            Z(t2, n2), w(t2, t2.l_G === e2.l_G, "moving among independent states"), w(t2, e2.ci.top - e2.top >= n2, "stack overflow"), t2.top -= n2;
            for (let r2 = 0; r2 < n2; r2++) e2.stack[e2.top] = new C.TValue(), C.setobj2s(e2, e2.top, t2.stack[t2.top + r2]), delete t2.stack[t2.top + r2], e2.top++;
          }
        };
      }, function(t, e, n) {
        "use strict";
        const { lua_assert: r } = n(4);
        const a = function(t2) {
          let e2 = t2.reader(t2.L, t2.data);
          if (null === e2) return -1;
          r(e2 instanceof Uint8Array, "Should only load binary of array of bytes");
          let n2 = e2.length;
          return 0 === n2 ? -1 : (t2.buffer = e2, t2.off = 0, t2.n = n2 - 1, t2.buffer[t2.off++]);
        };
        t.exports.EOZ = -1, t.exports.luaZ_buffer = function(t2) {
          return t2.buffer.subarray(0, t2.n);
        }, t.exports.luaZ_buffremove = function(t2, e2) {
          t2.n -= e2;
        }, t.exports.luaZ_fill = a, t.exports.luaZ_read = function(t2, e2, n2, r2) {
          for (; r2; ) {
            if (0 === t2.n) {
              if (-1 === a(t2)) return r2;
              t2.n++, t2.off--;
            }
            let u = r2 <= t2.n ? r2 : t2.n;
            for (let r3 = 0; r3 < u; r3++) e2[n2++] = t2.buffer[t2.off++];
            t2.n -= u, 0 === t2.n && (t2.buffer = null), r2 -= u;
          }
          return 0;
        }, t.exports.luaZ_resetbuffer = function(t2) {
          t2.n = 0;
        }, t.exports.luaZ_resizebuffer = function(t2, e2, n2) {
          let r2 = new Uint8Array(n2);
          e2.buffer && r2.set(e2.buffer), e2.buffer = r2;
        }, t.exports.MBuffer = class {
          constructor() {
            this.buffer = null, this.n = 0;
          }
        }, t.exports.ZIO = class {
          constructor(t2, e2, n2) {
            this.L = t2, r("function" == typeof e2, "ZIO requires a reader"), this.reader = e2, this.data = n2, this.n = 0, this.buffer = null, this.off = 0;
          }
          zgetc() {
            return this.n-- > 0 ? this.buffer[this.off++] : a(this);
          }
        };
      }, function(t, e, n) {
        "use strict";
        const { constant_types: { LUA_TBOOLEAN: r, LUA_TLNGSTR: a }, thread_status: { LUA_ERRSYNTAX: u }, to_luastring: l } = n(1), { LUA_MINBUFFER: s, MAX_INT: o, lua_assert: i } = n(4), c = n(11), _ = n(8), { lisdigit: f, lislalnum: p, lislalpha: L, lisspace: h, lisxdigit: d } = n(22), A = n(6), { luaS_bless: g, luaS_hash: T, luaS_hashlongstr: x, luaS_new: b } = n(10), O = n(9), { EOZ: k, luaZ_buffer: v, luaZ_buffremove: E, luaZ_resetbuffer: U, luaZ_resizebuffer: m } = n(19), N = l("_ENV", true), R = { TK_AND: 257, TK_BREAK: 258, TK_DO: 259, TK_ELSE: 260, TK_ELSEIF: 261, TK_END: 262, TK_FALSE: 263, TK_FOR: 264, TK_FUNCTION: 265, TK_GOTO: 266, TK_IF: 267, TK_IN: 268, TK_LOCAL: 269, TK_NIL: 270, TK_NOT: 271, TK_OR: 272, TK_REPEAT: 273, TK_RETURN: 274, TK_THEN: 275, TK_TRUE: 276, TK_UNTIL: 277, TK_WHILE: 278, TK_IDIV: 279, TK_CONCAT: 280, TK_DOTS: 281, TK_EQ: 282, TK_GE: 283, TK_LE: 284, TK_NE: 285, TK_SHL: 286, TK_SHR: 287, TK_DBCOLON: 288, TK_EOS: 289, TK_FLT: 290, TK_INT: 291, TK_NAME: 292, TK_STRING: 293 }, S = ["and", "break", "do", "else", "elseif", "end", "false", "for", "function", "goto", "if", "in", "local", "nil", "not", "or", "repeat", "return", "then", "true", "until", "while", "//", "..", "...", "==", ">=", "<=", "~=", "<<", ">>", "::", "<eof>", "<number>", "<integer>", "<name>", "<string>"].map((t2, e2) => l(t2));
        class w {
          constructor() {
            this.r = NaN, this.i = NaN, this.ts = null;
          }
        }
        class I {
          constructor() {
            this.token = NaN, this.seminfo = new w();
          }
        }
        const y = function(t2, e2) {
          let n2 = t2.buff;
          if (n2.n + 1 > n2.buffer.length) {
            n2.buffer.length >= o / 2 && H(t2, l("lexical element too long", true), 0);
            let e3 = 2 * n2.buffer.length;
            m(t2.L, n2, e3);
          }
          n2.buffer[n2.n++] = e2 < 0 ? 255 + e2 + 1 : e2;
        }, M = function(t2, e2) {
          if (e2 < 257) return A.luaO_pushfstring(t2.L, l("'%c'", true), e2);
          {
            let n2 = S[e2 - 257];
            return e2 < 289 ? A.luaO_pushfstring(t2.L, l("'%s'", true), n2) : n2;
          }
        }, P = function(t2) {
          return 10 === t2.current || 13 === t2.current;
        }, C = function(t2) {
          t2.current = t2.z.zgetc();
        }, D = function(t2) {
          y(t2, t2.current), C(t2);
        }, V = new A.TValue(r, true), B = function(t2, e2) {
          let n2 = t2.L, r2 = b(n2, e2), u2 = t2.h.strong.get(x(r2));
          if (u2) r2 = u2.key.tsvalue();
          else {
            let e3 = new A.TValue(a, r2);
            O.luaH_setfrom(n2, t2.h, e3, V);
          }
          return r2;
        }, G = function(t2) {
          let e2 = t2.current;
          i(P(t2)), C(t2), P(t2) && t2.current !== e2 && C(t2), ++t2.linenumber >= o && H(t2, l("chunk has too many lines", true), 0);
        }, K = function(t2, e2) {
          return t2.current === e2 && (C(t2), true);
        }, F = function(t2, e2) {
          return (t2.current === e2[0].charCodeAt(0) || t2.current === e2[1].charCodeAt(0)) && (D(t2), true);
        }, j = function(t2, e2) {
          let n2 = "Ee", r2 = t2.current;
          for (i(f(t2.current)), D(t2), 48 === r2 && F(t2, "xX") && (n2 = "Pp"); ; ) if (F(t2, n2) && F(t2, "-+"), d(t2.current)) D(t2);
          else {
            if (46 !== t2.current) break;
            D(t2);
          }
          let a2 = new A.TValue();
          return 0 === A.luaO_str2num(v(t2.buff), a2) && H(t2, l("malformed number", true), 290), a2.ttisinteger() ? (e2.i = a2.value, 291) : (i(a2.ttisfloat()), e2.r = a2.value, 290);
        }, H = function(t2, e2, n2) {
          e2 = c.luaG_addinfo(t2.L, e2, t2.source, t2.linenumber), n2 && A.luaO_pushfstring(t2.L, l("%s near %s"), e2, (function(t3, e3) {
            switch (e3) {
              case 292:
              case 293:
              case 290:
              case 291:
                return A.luaO_pushfstring(t3.L, l("'%s'", true), v(t3.buff));
              default:
                return M(t3, e3);
            }
          })(t2, n2)), _.luaD_throw(t2.L, u);
        }, X = function(t2) {
          let e2 = 0, n2 = t2.current;
          for (i(91 === n2 || 93 === n2), D(t2); 61 === t2.current; ) D(t2), e2++;
          return t2.current === n2 ? e2 : -e2 - 1;
        }, z = function(t2, e2, n2) {
          let r2 = t2.linenumber;
          D(t2), P(t2) && G(t2);
          let a2 = false;
          for (; !a2; ) switch (t2.current) {
            case k:
              H(t2, l(`unfinished long ${e2 ? "string" : "comment"} (starting at line ${r2})`), 289);
              break;
            case 93:
              X(t2) === n2 && (D(t2), a2 = true);
              break;
            case 10:
            case 13:
              y(t2, 10), G(t2), e2 || U(t2.buff);
              break;
            default:
              e2 ? D(t2) : C(t2);
          }
          e2 && (e2.ts = B(t2, t2.buff.buffer.subarray(2 + n2, t2.buff.n - (2 + n2))));
        }, Y = function(t2, e2, n2) {
          e2 || (t2.current !== k && D(t2), H(t2, n2, 293));
        }, J = function(t2) {
          return D(t2), Y(t2, d(t2.current), l("hexadecimal digit expected", true)), A.luaO_hexavalue(t2.current);
        }, Z = function(t2) {
          let e2 = J(t2);
          return e2 = (e2 << 4) + J(t2), E(t2.buff, 2), e2;
        }, q = function(t2) {
          let e2 = new Uint8Array(A.UTF8BUFFSZ), n2 = A.luaO_utf8esc(e2, (function(t3) {
            let e3 = 4;
            D(t3), Y(t3, 123 === t3.current, l("missing '{'", true));
            let n3 = J(t3);
            for (D(t3); d(t3.current); ) e3++, n3 = (n3 << 4) + A.luaO_hexavalue(t3.current), Y(t3, n3 <= 1114111, l("UTF-8 value too large", true)), D(t3);
            return Y(t3, 125 === t3.current, l("missing '}'", true)), C(t3), E(t3.buff, e3), n3;
          })(t2));
          for (; n2 > 0; n2--) y(t2, e2[A.UTF8BUFFSZ - n2]);
        }, W = function(t2) {
          let e2, n2 = 0;
          for (e2 = 0; e2 < 3 && f(t2.current); e2++) n2 = 10 * n2 + t2.current - 48, D(t2);
          return Y(t2, n2 <= 255, l("decimal escape too large", true)), E(t2.buff, e2), n2;
        }, Q = function(t2, e2, n2) {
          for (D(t2); t2.current !== e2; ) switch (t2.current) {
            case k:
              H(t2, l("unfinished string", true), 289);
              break;
            case 10:
            case 13:
              H(t2, l("unfinished string", true), 293);
              break;
            case 92: {
              let e3, n3;
              switch (D(t2), t2.current) {
                case 97:
                  n3 = 7, e3 = "read_save";
                  break;
                case 98:
                  n3 = 8, e3 = "read_save";
                  break;
                case 102:
                  n3 = 12, e3 = "read_save";
                  break;
                case 110:
                  n3 = 10, e3 = "read_save";
                  break;
                case 114:
                  n3 = 13, e3 = "read_save";
                  break;
                case 116:
                  n3 = 9, e3 = "read_save";
                  break;
                case 118:
                  n3 = 11, e3 = "read_save";
                  break;
                case 120:
                  n3 = Z(t2), e3 = "read_save";
                  break;
                case 117:
                  q(t2), e3 = "no_save";
                  break;
                case 10:
                case 13:
                  G(t2), n3 = 10, e3 = "only_save";
                  break;
                case 92:
                case 34:
                case 39:
                  n3 = t2.current, e3 = "read_save";
                  break;
                case k:
                  e3 = "no_save";
                  break;
                case 122:
                  for (E(t2.buff, 1), C(t2); h(t2.current); ) P(t2) ? G(t2) : C(t2);
                  e3 = "no_save";
                  break;
                default:
                  Y(t2, f(t2.current), l("invalid escape sequence", true)), n3 = W(t2), e3 = "only_save";
              }
              "read_save" === e3 && C(t2), "read_save" !== e3 && "only_save" !== e3 || (E(t2.buff, 1), y(t2, n3));
              break;
            }
            default:
              D(t2);
          }
          D(t2), n2.ts = B(t2, t2.buff.buffer.subarray(1, t2.buff.n - 1));
        }, $ = /* @__PURE__ */ Object.create(null);
        S.forEach((t2, e2) => $[T(t2)] = e2);
        const tt = function(t2, e2) {
          for (U(t2.buff); ; ) switch (i("number" == typeof t2.current), t2.current) {
            case 10:
            case 13:
              G(t2);
              break;
            case 32:
            case 12:
            case 9:
            case 11:
              C(t2);
              break;
            case 45:
              if (C(t2), 45 !== t2.current) return 45;
              if (C(t2), 91 === t2.current) {
                let e3 = X(t2);
                if (U(t2.buff), e3 >= 0) {
                  z(t2, null, e3), U(t2.buff);
                  break;
                }
              }
              for (; !P(t2) && t2.current !== k; ) C(t2);
              break;
            case 91: {
              let n2 = X(t2);
              return n2 >= 0 ? (z(t2, e2, n2), 293) : (-1 !== n2 && H(t2, l("invalid long string delimiter", true), 293), 91);
            }
            case 61:
              return C(t2), K(t2, 61) ? 282 : 61;
            case 60:
              return C(t2), K(t2, 61) ? 284 : K(t2, 60) ? 286 : 60;
            case 62:
              return C(t2), K(t2, 61) ? 283 : K(t2, 62) ? 287 : 62;
            case 47:
              return C(t2), K(t2, 47) ? 279 : 47;
            case 126:
              return C(t2), K(t2, 61) ? 285 : 126;
            case 58:
              return C(t2), K(t2, 58) ? 288 : 58;
            case 34:
            case 39:
              return Q(t2, t2.current, e2), 293;
            case 46:
              return D(t2), K(t2, 46) ? K(t2, 46) ? 281 : 280 : f(t2.current) ? j(t2, e2) : 46;
            case 48:
            case 49:
            case 50:
            case 51:
            case 52:
            case 53:
            case 54:
            case 55:
            case 56:
            case 57:
              return j(t2, e2);
            case k:
              return 289;
            default:
              if (L(t2.current)) {
                do {
                  D(t2);
                } while (p(t2.current));
                let n2 = B(t2, v(t2.buff));
                e2.ts = n2;
                let r2 = $[x(n2)];
                return void 0 !== r2 && r2 <= 22 ? r2 + 257 : 292;
              }
              {
                let e3 = t2.current;
                return C(t2), e3;
              }
          }
        };
        t.exports.FIRST_RESERVED = 257, t.exports.LUA_ENV = N, t.exports.LexState = class {
          constructor() {
            this.current = NaN, this.linenumber = NaN, this.lastline = NaN, this.t = new I(), this.lookahead = new I(), this.fs = null, this.L = null, this.z = null, this.buff = null, this.h = null, this.dyd = null, this.source = null, this.envn = null;
          }
        }, t.exports.RESERVED = R, t.exports.isreserved = function(t2) {
          let e2 = $[x(t2)];
          return void 0 !== e2 && e2 <= 22;
        }, t.exports.luaX_lookahead = function(t2) {
          return i(289 === t2.lookahead.token), t2.lookahead.token = tt(t2, t2.lookahead.seminfo), t2.lookahead.token;
        }, t.exports.luaX_newstring = B, t.exports.luaX_next = function(t2) {
          t2.lastline = t2.linenumber, 289 !== t2.lookahead.token ? (t2.t.token = t2.lookahead.token, t2.t.seminfo.i = t2.lookahead.seminfo.i, t2.t.seminfo.r = t2.lookahead.seminfo.r, t2.t.seminfo.ts = t2.lookahead.seminfo.ts, t2.lookahead.token = 289) : t2.t.token = tt(t2, t2.t.seminfo);
        }, t.exports.luaX_setinput = function(t2, e2, n2, r2, a2) {
          e2.t = { token: 0, seminfo: new w() }, e2.L = t2, e2.current = a2, e2.lookahead = { token: 289, seminfo: new w() }, e2.z = n2, e2.fs = null, e2.linenumber = 1, e2.lastline = 1, e2.source = r2, e2.envn = g(t2, N), m(t2, e2.buff, s);
        }, t.exports.luaX_syntaxerror = function(t2, e2) {
          H(t2, e2, t2.t.token);
        }, t.exports.luaX_token2str = M, t.exports.luaX_tokens = S;
      }, function(t, e, n) {
        "use strict";
        const { lua: r, lauxlib: a, lualib: u, to_luastring: l } = n(0), { LUA_MULTRET: s, LUA_OK: o, LUA_REGISTRYINDEX: i, LUA_RIDX_MAINTHREAD: c, LUA_TBOOLEAN: _, LUA_TFUNCTION: f, LUA_TLIGHTUSERDATA: p, LUA_TNIL: L, LUA_TNONE: h, LUA_TNUMBER: d, LUA_TSTRING: A, LUA_TTABLE: g, LUA_TTHREAD: T, LUA_TUSERDATA: x, lua_atnativeerror: b, lua_call: O, lua_getfield: k, lua_gettable: v, lua_gettop: E, lua_isnil: U, lua_isproxy: m, lua_newuserdata: N, lua_pcall: R, lua_pop: S, lua_pushboolean: w, lua_pushcfunction: I, lua_pushinteger: y, lua_pushlightuserdata: M, lua_pushliteral: P, lua_pushnil: C, lua_pushnumber: D, lua_pushstring: V, lua_pushvalue: B, lua_rawgeti: G, lua_rawgetp: K, lua_rawsetp: F, lua_rotate: j, lua_setfield: H, lua_settable: X, lua_settop: z, lua_toboolean: Y, lua_tojsstring: J, lua_tonumber: Z, lua_toproxy: q, lua_tothread: W, lua_touserdata: Q, lua_type: $ } = r, { luaL_argerror: tt, luaL_checkany: et, luaL_checkoption: nt, luaL_checkstack: rt, luaL_checkudata: at, luaL_error: ut, luaL_getmetafield: lt, luaL_newlib: st, luaL_newmetatable: ot, luaL_requiref: it, luaL_setfuncs: ct, luaL_setmetatable: _t, luaL_testudata: ft, luaL_tolstring: pt } = a, { luaopen_base: Lt } = u;
        const ht = "undefined" != typeof window ? window : "undefined" != typeof WorkerGlobalScope && self instanceof WorkerGlobalScope ? self : (0, eval)("this");
        let dt, At, gt;
        if ("undefined" != typeof Reflect) dt = Reflect.apply, At = Reflect.construct, gt = Reflect.deleteProperty;
        else {
          const t2 = Function.apply, e2 = Function.bind;
          dt = function(e3, n2, r2) {
            return t2.call(e3, n2, r2);
          }, At = function(t3, n2) {
            switch (n2.length) {
              case 0:
                return new t3();
              case 1:
                return new t3(n2[0]);
              case 2:
                return new t3(n2[0], n2[1]);
              case 3:
                return new t3(n2[0], n2[1], n2[2]);
              case 4:
                return new t3(n2[0], n2[1], n2[2], n2[3]);
            }
            let r2 = [null];
            return r2.push.apply(r2, n2), new (e2.apply(t3, r2))();
          }, gt = Function("t", "k", "delete t[k]");
        }
        const Tt = String.prototype.concat.bind(""), xt = function(t2) {
          return "object" == typeof t2 ? null !== t2 : "function" == typeof t2;
        }, bt = l("js object"), Ot = function(t2, e2) {
          let n2 = ft(t2, e2, bt);
          return n2 ? n2.data : void 0;
        }, kt = function(t2, e2) {
          return at(t2, e2, bt).data;
        }, vt = function(t2, e2) {
          N(t2).data = e2, _t(t2, bt);
        }, Et = function(t2) {
          G(t2, i, c);
          let e2 = W(t2, -1);
          return S(t2, 1), e2;
        }, Ut = /* @__PURE__ */ new WeakMap(), mt = function(t2, e2) {
          switch (typeof e2) {
            case "undefined":
              C(t2);
              break;
            case "number":
              D(t2, e2);
              break;
            case "string":
              V(t2, l(e2));
              break;
            case "boolean":
              w(t2, e2);
              break;
            case "symbol":
              M(t2, e2);
              break;
            case "function":
              if (m(e2, t2)) {
                e2(t2);
                break;
              }
            case "object":
              if (null === e2) {
                if (K(t2, i, null) !== x) throw Error("js library not loaded into lua_State");
                break;
              }
            default: {
              let n2 = Ut.get(Et(t2));
              if (!n2) throw Error("js library not loaded into lua_State");
              let r2 = n2.get(e2);
              r2 ? r2(t2) : (vt(t2, e2), r2 = q(t2, -1), n2.set(e2, r2));
            }
          }
        }, Nt = function(t2) {
          let e2 = Q(t2, 1);
          return mt(t2, e2), 1;
        }, Rt = function(t2, e2) {
          switch ($(t2, e2)) {
            case h:
            case L:
              return;
            case _:
              return Y(t2, e2);
            case p:
              return Q(t2, e2);
            case d:
              return Z(t2, e2);
            case A:
              return J(t2, e2);
            case x: {
              let n2 = Ot(t2, e2);
              if (void 0 !== n2) return n2;
            }
            case g:
            case f:
            case T:
            default:
              return Bt(t2, q(t2, e2));
          }
        }, St = function(t2, e2) {
          let n2 = R(t2, e2, 1, 0), r2 = Rt(t2, -1);
          switch (S(t2, 1), n2) {
            case o:
              return r2;
            default:
              throw r2;
          }
        }, wt = function(t2, e2, n2, r2, a2) {
          if (!xt(r2)) throw new TypeError("`args` argument must be an object");
          let u2 = +r2.length;
          u2 >= 0 || (u2 = 0), rt(t2, 2 + u2, null);
          let l2 = E(t2);
          e2(t2), mt(t2, n2);
          for (let e3 = 0; e3 < u2; e3++) mt(t2, r2[e3]);
          switch (R(t2, 1 + u2, a2, 0)) {
            case o: {
              let e3 = E(t2) - l2, n3 = new Array(e3);
              for (let r3 = 0; r3 < e3; r3++) n3[r3] = Rt(t2, l2 + r3 + 1);
              return z(t2, l2), n3;
            }
            default: {
              let e3 = Rt(t2, -1);
              throw z(t2, l2), e3;
            }
          }
        }, It = function(t2) {
          return v(t2, 1), 1;
        }, yt = function(t2, e2, n2) {
          return rt(t2, 3, null), I(t2, It), e2(t2), mt(t2, n2), St(t2, 2);
        }, Mt = function(t2, e2, n2) {
          switch (rt(t2, 3, null), I(t2, It), e2(t2), mt(t2, n2), R(t2, 2, 1, 0)) {
            case o: {
              let e3 = U(t2, -1);
              return S(t2, 1), !e3;
            }
            default: {
              let e3 = Rt(t2, -1);
              throw S(t2, 1), e3;
            }
          }
        }, Pt = function(t2, e2, n2, r2) {
          switch (rt(t2, 4, null), I(t2, function(t3) {
            return X(t3, 1), 0;
          }), e2(t2), mt(t2, n2), mt(t2, r2), R(t2, 3, 0, 0)) {
            case o:
              return;
            default: {
              let e3 = Rt(t2, -1);
              throw S(t2, 1), e3;
            }
          }
        }, Ct = function(t2, e2, n2) {
          switch (rt(t2, 4, null), I(t2, function(t3) {
            return X(t3, 1), 0;
          }), e2(t2), mt(t2, n2), C(t2), R(t2, 3, 0, 0)) {
            case o:
              return;
            default: {
              let e3 = Rt(t2, -1);
              throw S(t2, 1), e3;
            }
          }
        }, Dt = function(t2, e2) {
          return rt(t2, 2, null), I(t2, function(t3) {
            return pt(t3, 1), 1;
          }), e2(t2), St(t2, 1);
        }, Vt = function() {
          let t2 = this.L;
          rt(t2, 3, null);
          let e2 = E(t2);
          switch (this.iter(t2), this.state(t2), this.last(t2), R(t2, 2, s, 0)) {
            case o: {
              let n2;
              if (this.last = q(t2, e2 + 1), U(t2, -1)) n2 = { done: true, value: void 0 };
              else {
                let r2 = E(t2) - e2, a2 = new Array(r2);
                for (let n3 = 0; n3 < r2; n3++) a2[n3] = Rt(t2, e2 + n3 + 1);
                n2 = { done: false, value: a2 };
              }
              return z(t2, e2), n2;
            }
            default: {
              let e3 = Rt(t2, -1);
              throw S(t2, 1), e3;
            }
          }
        }, Bt = function(t2, e2) {
          const n2 = Et(t2);
          let r2 = function() {
            return wt(n2, e2, this, arguments, 1)[0];
          };
          r2.apply = function(t3, r3) {
            return wt(n2, e2, t3, r3, 1)[0];
          }, r2.invoke = function(t3, r3) {
            return wt(n2, e2, t3, r3, s);
          }, r2.get = function(t3) {
            return yt(n2, e2, t3);
          }, r2.has = function(t3) {
            return Mt(n2, e2, t3);
          }, r2.set = function(t3, r3) {
            return Pt(n2, e2, t3, r3);
          }, r2.delete = function(t3) {
            return Ct(n2, e2, t3);
          }, r2.toString = function() {
            return Dt(n2, e2);
          }, "function" == typeof Symbol && (r2[Symbol.toStringTag] = "Fengari object", r2[Symbol.iterator] = function() {
            return (function(t3, e3) {
              switch (rt(t3, 1, null), I(t3, function(t4) {
                return it(t4, l("_G"), Lt, 0), k(t4, -1, l("pairs")), e3(t4), O(t4, 1, 3), 3;
              }), R(t3, 0, 3, 0)) {
                case o: {
                  let e4 = q(t3, -3), n3 = q(t3, -2), r3 = q(t3, -1);
                  return S(t3, 3), { L: t3, iter: e4, state: n3, last: r3, next: Vt };
                }
                default: {
                  let e4 = Rt(t3, -1);
                  throw S(t3, 1), e4;
                }
              }
            })(n2, e2);
          }, Symbol.toPrimitive && (r2[Symbol.toPrimitive] = function(t3) {
            if ("string" === t3) return Dt(n2, e2);
          }));
          let a2 = Ut.get(n2);
          if (!a2) throw Error("js library not loaded into lua_State");
          return a2.set(r2, e2), r2;
        }, Gt = { new: function(t2) {
          let e2 = Rt(t2, 1), n2 = E(t2) - 1, r2 = new Array(n2);
          for (let e3 = 0; e3 < n2; e3++) r2[e3] = Rt(t2, e3 + 2);
          return mt(t2, At(e2, r2)), 1;
        }, tonumber: function(t2) {
          let e2 = Rt(t2, 1);
          return D(t2, +e2), 1;
        }, tostring: function(t2) {
          let e2 = Rt(t2, 1);
          return P(t2, Tt(e2)), 1;
        }, instanceof: function(t2) {
          let e2 = Rt(t2, 1), n2 = Rt(t2, 2);
          return w(t2, e2 instanceof n2), 1;
        }, typeof: function(t2) {
          let e2 = Rt(t2, 1);
          return P(t2, typeof e2), 1;
        } };
        if ("function" == typeof Symbol && Symbol.iterator) {
          const t2 = function(t3, e3) {
            let n2 = kt(t3, e3), r2 = n2[Symbol.iterator];
            r2 || tt(t3, e3, l("object not iterable"));
            let a2 = dt(r2, n2, []);
            return xt(a2) || tt(t3, e3, l("Result of the Symbol.iterator method is not an object")), a2;
          }, e2 = function(t3) {
            let e3 = Rt(t3, 1).next();
            return e3.done ? 0 : (mt(t3, e3.value), 1);
          };
          Gt.of = function(n2) {
            let r2 = t2(n2, 1);
            return I(n2, e2), mt(n2, r2), 2;
          };
        }
        if ("function" == typeof Proxy && "function" == typeof Symbol) {
          const t2 = /* @__PURE__ */ Symbol("lua_State"), e2 = /* @__PURE__ */ Symbol("fengari-proxy"), n2 = { apply: function(n3, r3, a3) {
            return wt(n3[t2], n3[e2], r3, a3, 1)[0];
          }, construct: function(n3, r3) {
            let a3 = n3[t2], u3 = n3[e2], s3 = r3.length;
            rt(a3, 2 + s3, null), u3(a3);
            let o3 = E(a3);
            if (lt(a3, o3, l("construct")) === L) throw S(a3, 1), new TypeError("not a constructor");
            j(a3, o3, 1);
            for (let t3 = 0; t3 < s3; t3++) mt(a3, r3[t3]);
            return St(a3, 1 + s3);
          }, defineProperty: function(n3, r3, a3) {
            let u3 = n3[t2], s3 = n3[e2];
            return rt(u3, 4, null), s3(u3), lt(u3, -1, l("defineProperty")) === L ? (S(u3, 1), false) : (j(u3, -2, 1), mt(u3, r3), mt(u3, a3), St(u3, 3));
          }, deleteProperty: function(n3, r3) {
            return Ct(n3[t2], n3[e2], r3);
          }, get: function(n3, r3) {
            return yt(n3[t2], n3[e2], r3);
          }, getOwnPropertyDescriptor: function(n3, r3) {
            let a3 = n3[t2], u3 = n3[e2];
            if (rt(a3, 3, null), u3(a3), lt(a3, -1, l("getOwnPropertyDescriptor")) !== L) return j(a3, -2, 1), mt(a3, r3), St(a3, 2);
            S(a3, 1);
          }, getPrototypeOf: function(n3) {
            let r3 = n3[t2], a3 = n3[e2];
            return rt(r3, 2, null), a3(r3), lt(r3, -1, l("getPrototypeOf")) === L ? (S(r3, 1), null) : (j(r3, -2, 1), St(r3, 1));
          }, has: function(n3, r3) {
            return Mt(n3[t2], n3[e2], r3);
          }, ownKeys: function(n3) {
            let r3 = n3[t2], a3 = n3[e2];
            if (rt(r3, 2, null), a3(r3), lt(r3, -1, l("ownKeys")) === L) throw S(r3, 1), Error("ownKeys unknown for fengari object");
            return j(r3, -2, 1), St(r3, 1);
          }, set: function(n3, r3, a3) {
            return Pt(n3[t2], n3[e2], r3, a3), true;
          }, setPrototypeOf: function(n3, r3) {
            let a3 = n3[t2], u3 = n3[e2];
            return rt(a3, 3, null), u3(a3), lt(a3, -1, l("setPrototypeOf")) === L ? (S(a3, 1), false) : (j(a3, -2, 1), mt(a3, r3), St(a3, 2));
          } }, r2 = function() {
            let t3 = function() {
            }.bind();
            return delete t3.length, delete t3.name, t3;
          }, a2 = Function("return ()=>void 0;"), u2 = function() {
            let t3 = a2();
            return delete t3.length, delete t3.name, t3;
          }, s2 = function(a3, l2, s3) {
            const o3 = Et(a3);
            let i3;
            switch (s3) {
              case "function":
                i3 = r2();
                break;
              case "arrow_function":
                i3 = u2();
                break;
              case "object":
                i3 = {};
                break;
              default:
                throw TypeError("invalid type to createproxy");
            }
            return i3[e2] = l2, i3[t2] = o3, new Proxy(i3, n2);
          }, o2 = ["function", "arrow_function", "object"], i2 = o2.map((t3) => l(t3));
          Gt.createproxy = function(t3) {
            et(t3, 1);
            let e3 = o2[nt(t3, 2, i2[0], i2)], n3 = s2(t3, q(t3, 1), e3);
            return mt(t3, n3), 1;
          };
        }
        let Kt = { __index: function(t2) {
          let e2 = kt(t2, 1), n2 = Rt(t2, 2);
          return mt(t2, e2[n2]), 1;
        }, __newindex: function(t2) {
          let e2 = kt(t2, 1), n2 = Rt(t2, 2), r2 = Rt(t2, 3);
          return void 0 === r2 ? gt(e2, n2) : e2[n2] = r2, 0;
        }, __tostring: function(t2) {
          let e2 = kt(t2, 1), n2 = Tt(e2);
          return V(t2, l(n2)), 1;
        }, __call: function(t2) {
          let e2, n2 = kt(t2, 1), r2 = E(t2) - 1, a2 = new Array(Math.max(0, r2 - 1));
          if (r2 > 0 && (e2 = Rt(t2, 2), r2-- > 0)) for (let e3 = 0; e3 < r2; e3++) a2[e3] = Rt(t2, e3 + 3);
          return mt(t2, dt(n2, e2, a2)), 1;
        }, __pairs: function(t2) {
          let e2, n2, r2, a2, u2 = kt(t2, 1);
          if ("function" != typeof Symbol || void 0 === (e2 = u2[/* @__PURE__ */ Symbol.for("__pairs")])) n2 = function(t3) {
            if (this.index >= this.keys.length) return;
            let e3 = this.keys[this.index++];
            return [e3, this.object[e3]];
          }, r2 = { object: u2, keys: Object.keys(u2), index: 0 };
          else {
            let s2 = dt(e2, u2, []);
            void 0 === s2 && ut(t2, l("bad '__pairs' result (object with keys 'iter', 'state', 'first' expected)")), void 0 === (n2 = s2.iter) && ut(t2, l("bad '__pairs' result (object.iter is missing)")), r2 = s2.state, a2 = s2.first;
          }
          return I(t2, function() {
            let e3 = Rt(t2, 1), r3 = Rt(t2, 2), a3 = dt(n2, e3, [r3]);
            if (void 0 === a3) return 0;
            Array.isArray(a3) || ut(t2, l("bad iterator result (Array or undefined expected)")), rt(t2, a3.length, null);
            for (let e4 = 0; e4 < a3.length; e4++) mt(t2, a3[e4]);
            return a3.length;
          }), mt(t2, r2), mt(t2, a2), 3;
        }, __len: function(t2) {
          let e2, n2, r2 = kt(t2, 1);
          return n2 = "function" != typeof Symbol || void 0 === (e2 = r2[/* @__PURE__ */ Symbol.for("__len")]) ? r2.length : dt(e2, r2, []), mt(t2, n2), 1;
        } };
        t.exports.FENGARI_INTEROP_VERSION = "0.1", t.exports.FENGARI_INTEROP_VERSION_NUM = 1, t.exports.FENGARI_INTEROP_RELEASE = "0.1.2", t.exports.checkjs = kt, t.exports.testjs = Ot, t.exports.pushjs = vt, t.exports.push = mt, t.exports.tojs = Rt, t.exports.luaopen_js = function(t2) {
          return Ut.set(Et(t2), /* @__PURE__ */ new WeakMap()), b(t2, Nt), st(t2, Gt), P(t2, "0.1"), H(t2, -2, l("_VERSION")), y(t2, 1), H(t2, -2, l("_VERSION_NUM")), P(t2, "0.1.2"), H(t2, -2, l("_RELEASE")), ot(t2, bt), ct(t2, Kt, 0), S(t2, 1), vt(t2, null), B(t2, -1), F(t2, i, null), H(t2, -2, l("null")), mt(t2, ht), H(t2, -2, l("global")), 1;
        };
      }, function(t, e, n) {
        "use strict";
        const { luastring_of: r } = n(1), a = r(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 8, 8, 8, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 12, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 22, 22, 22, 22, 22, 22, 22, 22, 22, 22, 4, 4, 4, 4, 4, 4, 4, 21, 21, 21, 21, 21, 21, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 4, 4, 4, 4, 5, 4, 21, 21, 21, 21, 21, 21, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 4, 4, 4, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
        t.exports.lisdigit = function(t2) {
          return 0 != (2 & a[t2 + 1]);
        }, t.exports.lislalnum = function(t2) {
          return 0 != (3 & a[t2 + 1]);
        }, t.exports.lislalpha = function(t2) {
          return 0 != (1 & a[t2 + 1]);
        }, t.exports.lisprint = function(t2) {
          return 0 != (4 & a[t2 + 1]);
        }, t.exports.lisspace = function(t2) {
          return 0 != (8 & a[t2 + 1]);
        }, t.exports.lisxdigit = function(t2) {
          return 0 != (16 & a[t2 + 1]);
        };
      }, function(t, e, n) {
        "use strict";
        const { LUA_MULTRET: r, to_luastring: a } = n(1), { BinOpr: { OPR_ADD: u, OPR_AND: l, OPR_BAND: s, OPR_BOR: o, OPR_BXOR: i, OPR_CONCAT: c, OPR_DIV: _, OPR_EQ: f, OPR_GE: p, OPR_GT: L, OPR_IDIV: h, OPR_LE: d, OPR_LT: A, OPR_MOD: g, OPR_MUL: T, OPR_NE: x, OPR_NOBINOPR: b, OPR_OR: O, OPR_POW: k, OPR_SHL: v, OPR_SHR: E, OPR_SUB: U }, UnOpr: { OPR_BNOT: m, OPR_LEN: N, OPR_MINUS: R, OPR_NOT: S, OPR_NOUNOPR: w }, NO_JUMP: I, getinstruction: y, luaK_checkstack: M, luaK_codeABC: P, luaK_codeABx: C, luaK_codeAsBx: D, luaK_codek: V, luaK_concat: B, luaK_dischargevars: G, luaK_exp2RK: K, luaK_exp2anyreg: F, luaK_exp2anyregup: j, luaK_exp2nextreg: H, luaK_exp2val: X, luaK_fixline: z, luaK_getlabel: Y, luaK_goiffalse: J, luaK_goiftrue: Z, luaK_indexed: q, luaK_infix: W, luaK_intK: Q, luaK_jump: $, luaK_jumpto: tt, luaK_nil: et, luaK_patchclose: nt, luaK_patchlist: rt, luaK_patchtohere: at, luaK_posfix: ut, luaK_prefix: lt, luaK_reserveregs: st, luaK_ret: ot, luaK_self: it, luaK_setlist: ct, luaK_setmultret: _t, luaK_setoneret: ft, luaK_setreturns: pt, luaK_storevar: Lt, luaK_stringK: ht } = n(35), dt = n(8), At = n(13), gt = n(20), { LUAI_MAXCCALLS: Tt, MAX_INT: xt, lua_assert: bt } = n(4), Ot = n(6), { OpCodesI: { OP_CALL: kt, OP_CLOSURE: vt, OP_FORLOOP: Et, OP_FORPREP: Ut, OP_GETUPVAL: mt, OP_MOVE: Nt, OP_NEWTABLE: Rt, OP_SETTABLE: St, OP_TAILCALL: wt, OP_TFORCALL: It, OP_TFORLOOP: yt, OP_VARARG: Mt }, LFIELDS_PER_FLUSH: Pt, SETARG_B: Ct, SETARG_C: Dt, SET_OPCODE: Vt } = n(16), { luaS_eqlngstr: Bt, luaS_new: Gt, luaS_newliteral: Kt } = n(10), Ft = n(9), jt = At.Proto, Ht = gt.RESERVED, Xt = function(t2) {
          return t2 === Jt.VCALL || t2 === Jt.VVARARG;
        }, zt = function(t2, e2) {
          return Bt(t2, e2);
        };
        class Yt {
          constructor() {
            this.previous = null, this.firstlabel = NaN, this.firstgoto = NaN, this.nactvar = NaN, this.upval = NaN, this.isloop = NaN;
          }
        }
        const Jt = { VVOID: 0, VNIL: 1, VTRUE: 2, VFALSE: 3, VK: 4, VKFLT: 5, VKINT: 6, VNONRELOC: 7, VLOCAL: 8, VUPVAL: 9, VINDEXED: 10, VJMP: 11, VRELOCABLE: 12, VCALL: 13, VVARARG: 14 };
        class Zt {
          constructor() {
            this.k = NaN, this.u = { ival: NaN, nval: NaN, info: NaN, ind: { idx: NaN, t: NaN, vt: NaN } }, this.t = NaN, this.f = NaN;
          }
          to(t2) {
            this.k = t2.k, this.u = t2.u, this.t = t2.t, this.f = t2.f;
          }
        }
        class qt {
          constructor() {
            this.f = null, this.prev = null, this.ls = null, this.bl = null, this.pc = NaN, this.lasttarget = NaN, this.jpc = NaN, this.nk = NaN, this.np = NaN, this.firstlocal = NaN, this.nlocvars = NaN, this.nactvar = NaN, this.nups = NaN, this.freereg = NaN;
          }
        }
        class Wt {
          constructor() {
            this.arr = [], this.n = NaN, this.size = NaN;
          }
        }
        const Qt = function(t2, e2) {
          t2.t.token = 0, gt.luaX_syntaxerror(t2, e2);
        }, $t = function(t2, e2) {
          gt.luaX_syntaxerror(t2, Ot.luaO_pushfstring(t2.L, a("%s expected", true), gt.luaX_token2str(t2, e2)));
        }, te = function(t2, e2, n2, r2) {
          e2 > n2 && (function(t3, e3, n3) {
            let r3 = t3.ls.L, u2 = t3.f.linedefined, l2 = 0 === u2 ? a("main function", true) : Ot.luaO_pushfstring(r3, a("function at line %d", true), u2), s2 = Ot.luaO_pushfstring(r3, a("too many %s (limit is %d) in %s", true), n3, e3, l2);
            gt.luaX_syntaxerror(t3.ls, s2);
          })(t2, n2, r2);
        }, ee = function(t2, e2) {
          return t2.t.token === e2 && (gt.luaX_next(t2), true);
        }, ne = function(t2, e2) {
          t2.t.token !== e2 && $t(t2, e2);
        }, re = function(t2, e2) {
          ne(t2, e2), gt.luaX_next(t2);
        }, ae = function(t2, e2, n2) {
          e2 || gt.luaX_syntaxerror(t2, n2);
        }, ue = function(t2, e2, n2, r2) {
          ee(t2, e2) || (r2 === t2.linenumber ? $t(t2, e2) : gt.luaX_syntaxerror(t2, Ot.luaO_pushfstring(t2.L, a("%s expected (to close %s at line %d)"), gt.luaX_token2str(t2, e2), gt.luaX_token2str(t2, n2), r2)));
        }, le = function(t2) {
          ne(t2, Ht.TK_NAME);
          let e2 = t2.t.seminfo.ts;
          return gt.luaX_next(t2), e2;
        }, se = function(t2, e2, n2) {
          t2.f = t2.t = I, t2.k = e2, t2.u.info = n2;
        }, oe = function(t2, e2, n2) {
          se(e2, Jt.VK, ht(t2.fs, n2));
        }, ie = function(t2, e2) {
          oe(t2, e2, le(t2));
        }, ce = function(t2, e2) {
          let n2 = t2.fs, r2 = t2.dyd, u2 = (function(t3, e3) {
            let n3 = t3.fs, r3 = n3.f;
            return r3.locvars[n3.nlocvars] = new Ot.LocVar(), r3.locvars[n3.nlocvars].varname = e3, n3.nlocvars++;
          })(t2, e2);
          te(n2, r2.actvar.n + 1 - n2.firstlocal, 200, a("local variables", true)), r2.actvar.arr[r2.actvar.n] = new class {
            constructor() {
              this.idx = NaN;
            }
          }(), r2.actvar.arr[r2.actvar.n].idx = u2, r2.actvar.n++;
        }, _e = function(t2, e2) {
          ce(t2, gt.luaX_newstring(t2, a(e2, true)));
        }, fe = function(t2, e2) {
          let n2 = t2.ls.dyd.actvar.arr[t2.firstlocal + e2].idx;
          return bt(n2 < t2.nlocvars), t2.f.locvars[n2];
        }, pe = function(t2, e2) {
          let n2 = t2.fs;
          for (n2.nactvar = n2.nactvar + e2; e2; e2--) fe(n2, n2.nactvar - e2).startpc = n2.pc;
        }, Le = function(t2, e2, n2) {
          let r2 = t2.f;
          return te(t2, t2.nups + 1, At.MAXUPVAL, a("upvalues", true)), r2.upvalues[t2.nups] = { instack: n2.k === Jt.VLOCAL, idx: n2.u.info, name: e2 }, t2.nups++;
        }, he = function(t2, e2, n2, r2) {
          if (null === t2) se(n2, Jt.VVOID, 0);
          else {
            let a2 = (function(t3, e3) {
              for (let n3 = t3.nactvar - 1; n3 >= 0; n3--) if (zt(e3, fe(t3, n3).varname)) return n3;
              return -1;
            })(t2, e2);
            if (a2 >= 0) se(n2, Jt.VLOCAL, a2), r2 || (function(t3, e3) {
              let n3 = t3.bl;
              for (; n3.nactvar > e3; ) n3 = n3.previous;
              n3.upval = 1;
            })(t2, a2);
            else {
              let r3 = (function(t3, e3) {
                let n3 = t3.f.upvalues;
                for (let r4 = 0; r4 < t3.nups; r4++) if (zt(n3[r4].name, e3)) return r4;
                return -1;
              })(t2, e2);
              if (r3 < 0) {
                if (he(t2.prev, e2, n2, 0), n2.k === Jt.VVOID) return;
                r3 = Le(t2, e2, n2);
              }
              se(n2, Jt.VUPVAL, r3);
            }
          }
        }, de = function(t2, e2) {
          let n2 = le(t2), r2 = t2.fs;
          if (he(r2, n2, e2, 1), e2.k === Jt.VVOID) {
            let a2 = new Zt();
            he(r2, t2.envn, e2, 1), bt(e2.k !== Jt.VVOID), oe(t2, a2, n2), q(r2, e2, a2);
          }
        }, Ae = function(t2, e2, n2, r2) {
          let a2 = t2.fs, u2 = e2 - n2;
          if (Xt(r2.k)) ++u2 < 0 && (u2 = 0), pt(a2, r2, u2), u2 > 1 && st(a2, u2 - 1);
          else if (r2.k !== Jt.VVOID && H(a2, r2), u2 > 0) {
            let t3 = a2.freereg;
            st(a2, u2), et(a2, t3, u2);
          }
          n2 > e2 && (t2.fs.freereg -= n2 - e2);
        }, ge = function(t2) {
          let e2 = t2.L;
          ++e2.nCcalls, te(t2.fs, e2.nCcalls, Tt, a("JS levels", true));
        }, Te = function(t2) {
          return t2.L.nCcalls--;
        }, xe = function(t2, e2, n2) {
          let r2 = t2.fs, u2 = t2.dyd.gt, l2 = u2.arr[e2];
          if (bt(zt(l2.name, n2.name)), l2.nactvar < n2.nactvar) {
            let e3 = fe(r2, l2.nactvar).varname, n3 = Ot.luaO_pushfstring(t2.L, a("<goto %s> at line %d jumps into the scope of local '%s'"), l2.name.getstr(), l2.line, e3.getstr());
            Qt(t2, n3);
          }
          rt(r2, l2.pc, n2.pc);
          for (let t3 = e2; t3 < u2.n - 1; t3++) u2.arr[t3] = u2.arr[t3 + 1];
          u2.n--;
        }, be = function(t2, e2) {
          let n2 = t2.fs.bl, r2 = t2.dyd, a2 = r2.gt.arr[e2];
          for (let u2 = n2.firstlabel; u2 < r2.label.n; u2++) {
            let l2 = r2.label.arr[u2];
            if (zt(l2.name, a2.name)) return a2.nactvar > l2.nactvar && (n2.upval || r2.label.n > n2.firstlabel) && nt(t2.fs, a2.pc, l2.nactvar), xe(t2, e2, l2), true;
          }
          return false;
        }, Oe = function(t2, e2, n2, r2, a2) {
          let u2 = e2.n;
          return e2.arr[u2] = new class {
            constructor() {
              this.name = null, this.pc = NaN, this.line = NaN, this.nactvar = NaN;
            }
          }(), e2.arr[u2].name = n2, e2.arr[u2].line = r2, e2.arr[u2].nactvar = t2.fs.nactvar, e2.arr[u2].pc = a2, e2.n = u2 + 1, u2;
        }, ke = function(t2, e2) {
          let n2 = t2.dyd.gt, r2 = t2.fs.bl.firstgoto;
          for (; r2 < n2.n; ) zt(n2.arr[r2].name, e2.name) ? xe(t2, r2, e2) : r2++;
        }, ve = function(t2, e2, n2) {
          e2.isloop = n2, e2.nactvar = t2.nactvar, e2.firstlabel = t2.ls.dyd.label.n, e2.firstgoto = t2.ls.dyd.gt.n, e2.upval = 0, e2.previous = t2.bl, t2.bl = e2, bt(t2.freereg === t2.nactvar);
        }, Ee = function(t2, e2, n2) {
          e2.prev = t2.fs, e2.ls = t2, t2.fs = e2, e2.pc = 0, e2.lasttarget = 0, e2.jpc = I, e2.freereg = 0, e2.nk = 0, e2.np = 0, e2.nups = 0, e2.nlocvars = 0, e2.nactvar = 0, e2.firstlocal = t2.dyd.actvar.n, e2.bl = null;
          let r2 = e2.f;
          r2.source = t2.source, r2.maxstacksize = 2, ve(e2, n2, false);
        }, Ue = function(t2) {
          let e2 = t2.bl, n2 = t2.ls;
          if (e2.previous && e2.upval) {
            let n3 = $(t2);
            nt(t2, n3, e2.nactvar), at(t2, n3);
          }
          e2.isloop && (function(t3) {
            let e3 = Kt(t3.L, "break"), n3 = Oe(t3, t3.dyd.label, e3, 0, t3.fs.pc);
            ke(t3, t3.dyd.label.arr[n3]);
          })(n2), t2.bl = e2.previous, (function(t3, e3) {
            for (t3.ls.dyd.actvar.n -= t3.nactvar - e3; t3.nactvar > e3; ) fe(t3, --t3.nactvar).endpc = t3.pc;
          })(t2, e2.nactvar), bt(e2.nactvar === t2.nactvar), t2.freereg = t2.nactvar, n2.dyd.label.n = e2.firstlabel, e2.previous ? (function(t3, e3) {
            let n3 = e3.firstgoto, r2 = t3.ls.dyd.gt;
            for (; n3 < r2.n; ) {
              let a2 = r2.arr[n3];
              a2.nactvar > e3.nactvar && (e3.upval && nt(t3, a2.pc, e3.nactvar), a2.nactvar = e3.nactvar), be(t3.ls, n3) || n3++;
            }
          })(t2, e2) : e2.firstgoto < n2.dyd.gt.n && (function(t3, e3) {
            let n3 = gt.isreserved(e3.name) ? "<%s> at line %d not inside a loop" : "no visible label '%s' for <goto> at line %d";
            n3 = Ot.luaO_pushfstring(t3.L, a(n3), e3.name.getstr(), e3.line), Qt(t3, n3);
          })(n2, n2.dyd.gt.arr[e2.firstgoto]);
        }, me = function(t2) {
          let e2 = t2.fs;
          ot(e2, 0, 0), Ue(e2), bt(null === e2.bl), t2.fs = e2.prev;
        }, Ne = function(t2, e2) {
          switch (t2.t.token) {
            case Ht.TK_ELSE:
            case Ht.TK_ELSEIF:
            case Ht.TK_END:
            case Ht.TK_EOS:
              return true;
            case Ht.TK_UNTIL:
              return e2;
            default:
              return false;
          }
        }, Re = function(t2) {
          for (; !Ne(t2, 1); ) {
            if (t2.t.token === Ht.TK_RETURN) return void en(t2);
            en(t2);
          }
        }, Se = function(t2, e2) {
          let n2 = t2.fs, r2 = new Zt();
          j(n2, e2), gt.luaX_next(t2), ie(t2, r2), q(n2, e2, r2);
        }, we = function(t2, e2) {
          gt.luaX_next(t2), je(t2, e2), X(t2.fs, e2), re(t2, 93);
        };
        const Ie = function(t2, e2) {
          let n2 = t2.fs, r2 = t2.fs.freereg, u2 = new Zt(), l2 = new Zt();
          t2.t.token === Ht.TK_NAME ? (te(n2, e2.nh, xt, a("items in a constructor", true)), ie(t2, u2)) : we(t2, u2), e2.nh++, re(t2, 61);
          let s2 = K(n2, u2);
          je(t2, l2), P(n2, St, e2.t.u.info, s2, K(n2, l2)), n2.freereg = r2;
        }, ye = function(t2, e2) {
          e2.v.k !== Jt.VVOID && (H(t2, e2.v), e2.v.k = Jt.VVOID, e2.tostore === Pt && (ct(t2, e2.t.u.info, e2.na, e2.tostore), e2.tostore = 0));
        }, Me = function(t2, e2) {
          je(t2, e2.v), te(t2.fs, e2.na, xt, a("items in a constructor", true)), e2.na++, e2.tostore++;
        }, Pe = function(t2, e2) {
          switch (t2.t.token) {
            case Ht.TK_NAME:
              61 !== gt.luaX_lookahead(t2) ? Me(t2, e2) : Ie(t2, e2);
              break;
            case 91:
              Ie(t2, e2);
              break;
            default:
              Me(t2, e2);
          }
        }, Ce = function(t2, e2) {
          let n2 = t2.fs, a2 = t2.linenumber, u2 = P(n2, Rt, 0, 0, 0), l2 = new class {
            constructor() {
              this.v = new Zt(), this.t = new Zt(), this.nh = NaN, this.na = NaN, this.tostore = NaN;
            }
          }();
          l2.na = l2.nh = l2.tostore = 0, l2.t = e2, se(e2, Jt.VRELOCABLE, u2), se(l2.v, Jt.VVOID, 0), H(t2.fs, e2), re(t2, 123);
          do {
            if (bt(l2.v.k === Jt.VVOID || l2.tostore > 0), 125 === t2.t.token) break;
            ye(n2, l2), Pe(t2, l2);
          } while (ee(t2, 44) || ee(t2, 59));
          ue(t2, 125, 123, a2), (function(t3, e3) {
            0 !== e3.tostore && (Xt(e3.v.k) ? (_t(t3, e3.v), ct(t3, e3.t.u.info, e3.na, r), e3.na--) : (e3.v.k !== Jt.VVOID && H(t3, e3.v), ct(t3, e3.t.u.info, e3.na, e3.tostore)));
          })(n2, l2), Ct(n2.f.code[u2], Ot.luaO_int2fb(l2.na)), Dt(n2.f.code[u2], Ot.luaO_int2fb(l2.nh));
        }, De = function(t2, e2, n2, r2) {
          let u2 = new qt(), l2 = new Yt();
          u2.f = (function(t3) {
            let e3 = t3.L, n3 = new jt(e3), r3 = t3.fs;
            return r3.f.p[r3.np++] = n3, n3;
          })(t2), u2.f.linedefined = r2, Ee(t2, u2, l2), re(t2, 40), n2 && (_e(t2, "self"), pe(t2, 1)), (function(t3) {
            let e3 = t3.fs, n3 = e3.f, r3 = 0;
            if (n3.is_vararg = false, 41 !== t3.t.token) do {
              switch (t3.t.token) {
                case Ht.TK_NAME:
                  ce(t3, le(t3)), r3++;
                  break;
                case Ht.TK_DOTS:
                  gt.luaX_next(t3), n3.is_vararg = true;
                  break;
                default:
                  gt.luaX_syntaxerror(t3, a("<name> or '...' expected", true));
              }
            } while (!n3.is_vararg && ee(t3, 44));
            pe(t3, r3), n3.numparams = e3.nactvar, st(e3, e3.nactvar);
          })(t2), re(t2, 41), Re(t2), u2.f.lastlinedefined = t2.linenumber, ue(t2, Ht.TK_END, Ht.TK_FUNCTION, r2), (function(t3, e3) {
            let n3 = t3.fs.prev;
            se(e3, Jt.VRELOCABLE, C(n3, vt, 0, n3.np - 1)), H(n3, e3);
          })(t2, e2), me(t2);
        }, Ve = function(t2, e2) {
          let n2 = 1;
          for (je(t2, e2); ee(t2, 44); ) H(t2.fs, e2), je(t2, e2), n2++;
          return n2;
        }, Be = function(t2, e2, n2) {
          let u2, l2 = t2.fs, s2 = new Zt();
          switch (t2.t.token) {
            case 40:
              gt.luaX_next(t2), 41 === t2.t.token ? s2.k = Jt.VVOID : (Ve(t2, s2), _t(l2, s2)), ue(t2, 41, 40, n2);
              break;
            case 123:
              Ce(t2, s2);
              break;
            case Ht.TK_STRING:
              oe(t2, s2, t2.t.seminfo.ts), gt.luaX_next(t2);
              break;
            default:
              gt.luaX_syntaxerror(t2, a("function arguments expected", true));
          }
          bt(e2.k === Jt.VNONRELOC);
          let o2 = e2.u.info;
          Xt(s2.k) ? u2 = r : (s2.k !== Jt.VVOID && H(l2, s2), u2 = l2.freereg - (o2 + 1)), se(e2, Jt.VCALL, P(l2, kt, o2, u2 + 1, 2)), z(l2, n2), l2.freereg = o2 + 1;
        }, Ge = function(t2, e2) {
          let n2 = t2.fs, r2 = t2.linenumber;
          for (!(function(t3, e3) {
            switch (t3.t.token) {
              case 40: {
                let n3 = t3.linenumber;
                return gt.luaX_next(t3), je(t3, e3), ue(t3, 41, 40, n3), void G(t3.fs, e3);
              }
              case Ht.TK_NAME:
                return void de(t3, e3);
              default:
                gt.luaX_syntaxerror(t3, a("unexpected symbol", true));
            }
          })(t2, e2); ; ) switch (t2.t.token) {
            case 46:
              Se(t2, e2);
              break;
            case 91: {
              let r3 = new Zt();
              j(n2, e2), we(t2, r3), q(n2, e2, r3);
              break;
            }
            case 58: {
              let a2 = new Zt();
              gt.luaX_next(t2), ie(t2, a2), it(n2, e2, a2), Be(t2, e2, r2);
              break;
            }
            case 40:
            case Ht.TK_STRING:
            case 123:
              H(n2, e2), Be(t2, e2, r2);
              break;
            default:
              return;
          }
        }, Ke = [{ left: 10, right: 10 }, { left: 10, right: 10 }, { left: 11, right: 11 }, { left: 11, right: 11 }, { left: 14, right: 13 }, { left: 11, right: 11 }, { left: 11, right: 11 }, { left: 6, right: 6 }, { left: 4, right: 4 }, { left: 5, right: 5 }, { left: 7, right: 7 }, { left: 7, right: 7 }, { left: 9, right: 8 }, { left: 3, right: 3 }, { left: 3, right: 3 }, { left: 3, right: 3 }, { left: 3, right: 3 }, { left: 3, right: 3 }, { left: 3, right: 3 }, { left: 2, right: 2 }, { left: 1, right: 1 }], Fe = function(t2, e2, n2) {
          ge(t2);
          let r2 = (function(t3) {
            switch (t3) {
              case Ht.TK_NOT:
                return S;
              case 45:
                return R;
              case 126:
                return m;
              case 35:
                return N;
              default:
                return w;
            }
          })(t2.t.token);
          if (r2 !== w) {
            let n3 = t2.linenumber;
            gt.luaX_next(t2), Fe(t2, e2, 12), lt(t2.fs, r2, e2, n3);
          } else !(function(t3, e3) {
            switch (t3.t.token) {
              case Ht.TK_FLT:
                se(e3, Jt.VKFLT, 0), e3.u.nval = t3.t.seminfo.r;
                break;
              case Ht.TK_INT:
                se(e3, Jt.VKINT, 0), e3.u.ival = t3.t.seminfo.i;
                break;
              case Ht.TK_STRING:
                oe(t3, e3, t3.t.seminfo.ts);
                break;
              case Ht.TK_NIL:
                se(e3, Jt.VNIL, 0);
                break;
              case Ht.TK_TRUE:
                se(e3, Jt.VTRUE, 0);
                break;
              case Ht.TK_FALSE:
                se(e3, Jt.VFALSE, 0);
                break;
              case Ht.TK_DOTS: {
                let n3 = t3.fs;
                ae(t3, n3.f.is_vararg, a("cannot use '...' outside a vararg function", true)), se(e3, Jt.VVARARG, P(n3, Mt, 0, 1, 0));
                break;
              }
              case 123:
                return void Ce(t3, e3);
              case Ht.TK_FUNCTION:
                return gt.luaX_next(t3), void De(t3, e3, 0, t3.linenumber);
              default:
                return void Ge(t3, e3);
            }
            gt.luaX_next(t3);
          })(t2, e2);
          let I2 = (function(t3) {
            switch (t3) {
              case 43:
                return u;
              case 45:
                return U;
              case 42:
                return T;
              case 37:
                return g;
              case 94:
                return k;
              case 47:
                return _;
              case Ht.TK_IDIV:
                return h;
              case 38:
                return s;
              case 124:
                return o;
              case 126:
                return i;
              case Ht.TK_SHL:
                return v;
              case Ht.TK_SHR:
                return E;
              case Ht.TK_CONCAT:
                return c;
              case Ht.TK_NE:
                return x;
              case Ht.TK_EQ:
                return f;
              case 60:
                return A;
              case Ht.TK_LE:
                return d;
              case 62:
                return L;
              case Ht.TK_GE:
                return p;
              case Ht.TK_AND:
                return l;
              case Ht.TK_OR:
                return O;
              default:
                return b;
            }
          })(t2.t.token);
          for (; I2 !== b && Ke[I2].left > n2; ) {
            let n3 = new Zt(), r3 = t2.linenumber;
            gt.luaX_next(t2), W(t2.fs, I2, e2);
            let a2 = Fe(t2, n3, Ke[I2].right);
            ut(t2.fs, I2, e2, n3, r3), I2 = a2;
          }
          return Te(t2), I2;
        }, je = function(t2, e2) {
          Fe(t2, e2, 0);
        }, He = function(t2) {
          let e2 = t2.fs, n2 = new Yt();
          ve(e2, n2, 0), Re(t2), Ue(e2);
        };
        class Xe {
          constructor() {
            this.prev = null, this.v = new Zt();
          }
        }
        const ze = function(t2, e2, n2) {
          let r2 = new Zt();
          if (ae(t2, (function(t3) {
            return Jt.VLOCAL <= t3 && t3 <= Jt.VINDEXED;
          })(e2.v.k), a("syntax error", true)), ee(t2, 44)) {
            let r3 = new Xe();
            r3.prev = e2, Ge(t2, r3.v), r3.v.k !== Jt.VINDEXED && (function(t3, e3, n3) {
              let r4 = t3.fs, a2 = r4.freereg, u2 = false;
              for (; e3; e3 = e3.prev) e3.v.k === Jt.VINDEXED && (e3.v.u.ind.vt === n3.k && e3.v.u.ind.t === n3.u.info && (u2 = true, e3.v.u.ind.vt = Jt.VLOCAL, e3.v.u.ind.t = a2), n3.k === Jt.VLOCAL && e3.v.u.ind.idx === n3.u.info && (u2 = true, e3.v.u.ind.idx = a2));
              if (u2) {
                let t4 = n3.k === Jt.VLOCAL ? Nt : mt;
                P(r4, t4, a2, n3.u.info, 0), st(r4, 1);
              }
            })(t2, e2, r3.v), te(t2.fs, n2 + t2.L.nCcalls, Tt, a("JS levels", true)), ze(t2, r3, n2 + 1);
          } else {
            re(t2, 61);
            let a2 = Ve(t2, r2);
            if (a2 === n2) return ft(t2.fs, r2), void Lt(t2.fs, e2.v, r2);
            Ae(t2, n2, a2, r2);
          }
          se(r2, Jt.VNONRELOC, t2.fs.freereg - 1), Lt(t2.fs, e2.v, r2);
        }, Ye = function(t2) {
          let e2 = new Zt();
          return je(t2, e2), e2.k === Jt.VNIL && (e2.k = Jt.VFALSE), Z(t2.fs, e2), e2.f;
        }, Je = function(t2, e2) {
          let n2, r2 = t2.linenumber;
          ee(t2, Ht.TK_GOTO) ? n2 = le(t2) : (gt.luaX_next(t2), n2 = Kt(t2.L, "break"));
          let a2 = Oe(t2, t2.dyd.gt, n2, r2, e2);
          be(t2, a2);
        }, Ze = function(t2, e2, n2) {
          let r2, u2 = t2.fs, l2 = t2.dyd.label;
          !(function(t3, e3, n3) {
            for (let r3 = t3.bl.firstlabel; r3 < e3.n; r3++) if (zt(n3, e3.arr[r3].name)) {
              let u3 = Ot.luaO_pushfstring(t3.ls.L, a("label '%s' already defined on line %d", true), n3.getstr(), e3.arr[r3].line);
              Qt(t3.ls, u3);
            }
          })(u2, l2, e2), re(t2, Ht.TK_DBCOLON), r2 = Oe(t2, l2, e2, n2, Y(u2)), (function(t3) {
            for (; 59 === t3.t.token || t3.t.token === Ht.TK_DBCOLON; ) en(t3);
          })(t2), Ne(t2, 0) && (l2.arr[r2].nactvar = u2.bl.nactvar), ke(t2, l2.arr[r2]);
        }, qe = function(t2) {
          let e2 = new Zt();
          return je(t2, e2), H(t2.fs, e2), bt(e2.k === Jt.VNONRELOC), e2.u.info;
        }, We = function(t2, e2, n2, r2, a2) {
          let u2, l2 = new Yt(), s2 = t2.fs;
          pe(t2, 3), re(t2, Ht.TK_DO);
          let o2 = a2 ? D(s2, Ut, e2, I) : $(s2);
          ve(s2, l2, 0), pe(t2, r2), st(s2, r2), He(t2), Ue(s2), at(s2, o2), a2 ? u2 = D(s2, Et, e2, I) : (P(s2, It, e2, 0, r2), z(s2, n2), u2 = D(s2, yt, e2 + 2, I)), rt(s2, u2, o2 + 1), z(s2, n2);
        }, Qe = function(t2, e2) {
          let n2 = t2.fs, r2 = new Yt();
          ve(n2, r2, 1), gt.luaX_next(t2);
          let u2 = le(t2);
          switch (t2.t.token) {
            case 61:
              !(function(t3, e3, n3) {
                let r3 = t3.fs, a2 = r3.freereg;
                _e(t3, "(for index)"), _e(t3, "(for limit)"), _e(t3, "(for step)"), ce(t3, e3), re(t3, 61), qe(t3), re(t3, 44), qe(t3), ee(t3, 44) ? qe(t3) : (V(r3, r3.freereg, Q(r3, 1)), st(r3, 1)), We(t3, a2, n3, 1, 1);
              })(t2, u2, e2);
              break;
            case 44:
            case Ht.TK_IN:
              !(function(t3, e3) {
                let n3 = t3.fs, r3 = new Zt(), a2 = 4, u3 = n3.freereg;
                for (_e(t3, "(for generator)"), _e(t3, "(for state)"), _e(t3, "(for control)"), ce(t3, e3); ee(t3, 44); ) ce(t3, le(t3)), a2++;
                re(t3, Ht.TK_IN);
                let l2 = t3.linenumber;
                Ae(t3, 3, Ve(t3, r3), r3), M(n3, 3), We(t3, u3, l2, a2 - 3, 0);
              })(t2, u2);
              break;
            default:
              gt.luaX_syntaxerror(t2, a("'=' or 'in' expected", true));
          }
          ue(t2, Ht.TK_END, Ht.TK_FOR, e2), Ue(n2);
        }, $e = function(t2, e2) {
          let n2, r2 = new Yt(), a2 = t2.fs, u2 = new Zt();
          if (gt.luaX_next(t2), je(t2, u2), re(t2, Ht.TK_THEN), t2.t.token === Ht.TK_GOTO || t2.t.token === Ht.TK_BREAK) {
            for (J(t2.fs, u2), ve(a2, r2, false), Je(t2, u2.t); ee(t2, 59); ) ;
            if (Ne(t2, 0)) return Ue(a2), e2;
            n2 = $(a2);
          } else Z(t2.fs, u2), ve(a2, r2, false), n2 = u2.f;
          return Re(t2), Ue(a2), t2.t.token !== Ht.TK_ELSE && t2.t.token !== Ht.TK_ELSEIF || (e2 = B(a2, e2, $(a2))), at(a2, n2), e2;
        }, tn = function(t2, e2) {
          let n2 = new Zt(), r2 = new Zt();
          gt.luaX_next(t2);
          let a2 = (function(t3, e3) {
            let n3 = 0;
            for (de(t3, e3); 46 === t3.t.token; ) Se(t3, e3);
            return 58 === t3.t.token && (n3 = 1, Se(t3, e3)), n3;
          })(t2, n2);
          De(t2, r2, a2, e2), Lt(t2.fs, n2, r2), z(t2.fs, e2);
        }, en = function(t2) {
          let e2 = t2.linenumber;
          switch (ge(t2), t2.t.token) {
            case 59:
              gt.luaX_next(t2);
              break;
            case Ht.TK_IF:
              !(function(t3, e3) {
                let n2 = t3.fs, r2 = I;
                for (r2 = $e(t3, r2); t3.t.token === Ht.TK_ELSEIF; ) r2 = $e(t3, r2);
                ee(t3, Ht.TK_ELSE) && He(t3), ue(t3, Ht.TK_END, Ht.TK_IF, e3), at(n2, r2);
              })(t2, e2);
              break;
            case Ht.TK_WHILE:
              !(function(t3, e3) {
                let n2 = t3.fs, r2 = new Yt();
                gt.luaX_next(t3);
                let a2 = Y(n2), u2 = Ye(t3);
                ve(n2, r2, 1), re(t3, Ht.TK_DO), He(t3), tt(n2, a2), ue(t3, Ht.TK_END, Ht.TK_WHILE, e3), Ue(n2), at(n2, u2);
              })(t2, e2);
              break;
            case Ht.TK_DO:
              gt.luaX_next(t2), He(t2), ue(t2, Ht.TK_END, Ht.TK_DO, e2);
              break;
            case Ht.TK_FOR:
              Qe(t2, e2);
              break;
            case Ht.TK_REPEAT:
              !(function(t3, e3) {
                let n2 = t3.fs, r2 = Y(n2), a2 = new Yt(), u2 = new Yt();
                ve(n2, a2, 1), ve(n2, u2, 0), gt.luaX_next(t3), Re(t3), ue(t3, Ht.TK_UNTIL, Ht.TK_REPEAT, e3);
                let l2 = Ye(t3);
                u2.upval && nt(n2, l2, u2.nactvar), Ue(n2), rt(n2, l2, r2), Ue(n2);
              })(t2, e2);
              break;
            case Ht.TK_FUNCTION:
              tn(t2, e2);
              break;
            case Ht.TK_LOCAL:
              gt.luaX_next(t2), ee(t2, Ht.TK_FUNCTION) ? (function(t3) {
                let e3 = new Zt(), n2 = t3.fs;
                ce(t3, le(t3)), pe(t3, 1), De(t3, e3, 0, t3.linenumber), fe(n2, e3.u.info).startpc = n2.pc;
              })(t2) : (function(t3) {
                let e3, n2 = 0, r2 = new Zt();
                do {
                  ce(t3, le(t3)), n2++;
                } while (ee(t3, 44));
                ee(t3, 61) ? e3 = Ve(t3, r2) : (r2.k = Jt.VVOID, e3 = 0), Ae(t3, n2, e3, r2), pe(t3, n2);
              })(t2);
              break;
            case Ht.TK_DBCOLON:
              gt.luaX_next(t2), Ze(t2, le(t2), e2);
              break;
            case Ht.TK_RETURN:
              gt.luaX_next(t2), (function(t3) {
                let e3, n2, a2 = t3.fs, u2 = new Zt();
                Ne(t3, 1) || 59 === t3.t.token ? e3 = n2 = 0 : (n2 = Ve(t3, u2), Xt(u2.k) ? (_t(a2, u2), u2.k === Jt.VCALL && 1 === n2 && (Vt(y(a2, u2), wt), bt(y(a2, u2).A === a2.nactvar)), e3 = a2.nactvar, n2 = r) : 1 === n2 ? e3 = F(a2, u2) : (H(a2, u2), e3 = a2.nactvar, bt(n2 === a2.freereg - e3))), ot(a2, e3, n2), ee(t3, 59);
              })(t2);
              break;
            case Ht.TK_BREAK:
            case Ht.TK_GOTO:
              Je(t2, $(t2.fs));
              break;
            default:
              !(function(t3) {
                let e3 = t3.fs, n2 = new Xe();
                Ge(t3, n2.v), 61 === t3.t.token || 44 === t3.t.token ? (n2.prev = null, ze(t3, n2, 1)) : (ae(t3, n2.v.k === Jt.VCALL, a("syntax error", true)), Dt(y(e3, n2.v), 1));
              })(t2);
          }
          bt(t2.fs.f.maxstacksize >= t2.fs.freereg && t2.fs.freereg >= t2.fs.nactvar), t2.fs.freereg = t2.fs.nactvar, Te(t2);
        };
        t.exports.Dyndata = class {
          constructor() {
            this.actvar = { arr: [], n: NaN, size: NaN }, this.gt = new Wt(), this.label = new Wt();
          }
        }, t.exports.expkind = Jt, t.exports.expdesc = Zt, t.exports.luaY_parser = function(t2, e2, n2, r2, a2, u2) {
          let l2 = new gt.LexState(), s2 = new qt(), o2 = At.luaF_newLclosure(t2, 1);
          return dt.luaD_inctop(t2), t2.stack[t2.top - 1].setclLvalue(o2), l2.h = Ft.luaH_new(t2), dt.luaD_inctop(t2), t2.stack[t2.top - 1].sethvalue(l2.h), s2.f = o2.p = new jt(t2), s2.f.source = Gt(t2, a2), l2.buff = n2, l2.dyd = r2, r2.actvar.n = r2.gt.n = r2.label.n = 0, gt.luaX_setinput(t2, l2, e2, s2.f.source, u2), (function(t3, e3) {
            let n3 = new Yt(), r3 = new Zt();
            Ee(t3, e3, n3), e3.f.is_vararg = true, se(r3, Jt.VLOCAL, 0), Le(e3, t3.envn, r3), gt.luaX_next(t3), Re(t3), ne(t3, Ht.TK_EOS), me(t3);
          })(l2, s2), bt(!s2.prev && 1 === s2.nups && !l2.fs), bt(0 === r2.actvar.n && 0 === r2.gt.n && 0 === r2.label.n), delete t2.stack[--t2.top], o2;
        }, t.exports.vkisinreg = function(t2) {
          return t2 === Jt.VNONRELOC || t2 === Jt.VLOCAL;
        };
      }, function(t, e, n) {
        "use strict";
        const { LUA_MULTRET: r, LUA_OK: a, LUA_TFUNCTION: u, LUA_TNIL: l, LUA_TNONE: s, LUA_TNUMBER: o, LUA_TSTRING: i, LUA_TTABLE: c, LUA_VERSION: _, LUA_YIELD: f, lua_call: p, lua_callk: L, lua_concat: h, lua_error: d, lua_getglobal: A, lua_geti: g, lua_getmetatable: T, lua_gettop: x, lua_insert: b, lua_isnil: O, lua_isnone: k, lua_isstring: v, lua_load: E, lua_next: U, lua_pcallk: m, lua_pop: N, lua_pushboolean: R, lua_pushcfunction: S, lua_pushglobaltable: w, lua_pushinteger: I, lua_pushliteral: y, lua_pushnil: M, lua_pushstring: P, lua_pushvalue: C, lua_rawequal: D, lua_rawget: V, lua_rawlen: B, lua_rawset: G, lua_remove: K, lua_replace: F, lua_rotate: j, lua_setfield: H, lua_setmetatable: X, lua_settop: z, lua_setupvalue: Y, lua_stringtonumber: J, lua_toboolean: Z, lua_tolstring: q, lua_tostring: W, lua_type: Q, lua_typename: $ } = n(2), { luaL_argcheck: tt, luaL_checkany: et, luaL_checkinteger: nt, luaL_checkoption: rt, luaL_checkstack: at, luaL_checktype: ut, luaL_error: lt, luaL_getmetafield: st, luaL_loadbufferx: ot, luaL_loadfile: it, luaL_loadfilex: ct, luaL_optinteger: _t, luaL_optstring: ft, luaL_setfuncs: pt, luaL_tolstring: Lt, luaL_where: ht } = n(7), { to_jsstring: dt, to_luastring: At } = n(5);
        let gt, Tt;
        if ("function" == typeof TextDecoder) {
          let t2 = "", e2 = new TextDecoder("utf-8");
          gt = function(n3) {
            t2 += e2.decode(n3, { stream: true });
          };
          let n2 = new Uint8Array(0);
          Tt = function() {
            t2 += e2.decode(n2), console.log(t2), t2 = "";
          };
        } else {
          let t2 = [];
          gt = function(e2) {
            try {
              e2 = dt(e2);
            } catch (t3) {
              let n2 = new Uint8Array(e2.length);
              n2.set(e2), e2 = n2;
            }
            t2.push(e2);
          }, Tt = function() {
            console.log.apply(console.log, t2), t2 = [];
          };
        }
        const xt = ["stop", "restart", "collect", "count", "step", "setpause", "setstepmul", "isrunning"].map((t2) => At(t2)), bt = function(t2) {
          return ut(t2, 1, c), z(t2, 2), U(t2, 1) ? 2 : (M(t2), 1);
        }, Ot = function(t2) {
          let e2 = nt(t2, 2) + 1;
          return I(t2, e2), g(t2, 1, e2) === l ? 1 : 2;
        }, kt = function(t2) {
          let e2 = _t(t2, 2, 1);
          return z(t2, 1), Q(t2, 1) === i && e2 > 0 && (ht(t2, e2), C(t2, 1), h(t2, 2)), d(t2);
        }, vt = function(t2, e2, n2) {
          return e2 !== a && e2 !== f ? (R(t2, 0), C(t2, -2), 2) : x(t2) - n2;
        }, Et = function(t2, e2, n2) {
          return e2 === a ? (0 !== n2 && (C(t2, n2), Y(t2, -2, 1) || N(t2, 1)), 1) : (M(t2), b(t2, -2), 2);
        }, Ut = function(t2, e2) {
          return at(t2, 2, "too many nested functions"), C(t2, 1), p(t2, 0, 1), O(t2, -1) ? (N(t2, 1), null) : (v(t2, -1) || lt(t2, At("reader function must return a string")), F(t2, 5), W(t2, 5));
        }, mt = function(t2, e2, n2) {
          return x(t2) - 1;
        }, Nt = { assert: function(t2) {
          return Z(t2, 1) ? x(t2) : (et(t2, 1), K(t2, 1), y(t2, "assertion failed!"), z(t2, 1), kt(t2));
        }, collectgarbage: function(t2) {
          rt(t2, 1, "collect", xt), _t(t2, 2, 0), lt(t2, At("lua_gc not implemented"));
        }, dofile: function(t2) {
          let e2 = ft(t2, 1, null);
          return z(t2, 1), it(t2, e2) !== a ? d(t2) : (L(t2, 0, r, 0, mt), mt(t2));
        }, error: kt, getmetatable: function(t2) {
          return et(t2, 1), T(t2, 1) ? (st(t2, 1, At("__metatable", true)), 1) : (M(t2), 1);
        }, ipairs: function(t2) {
          return et(t2, 1), S(t2, Ot), C(t2, 1), I(t2, 0), 3;
        }, load: function(t2) {
          let e2, n2 = W(t2, 1), r2 = ft(t2, 3, "bt"), a2 = k(t2, 4) ? 0 : 4;
          if (null !== n2) {
            let a3 = ft(t2, 2, n2);
            e2 = ot(t2, n2, n2.length, a3, r2);
          } else {
            let n3 = ft(t2, 2, "=(load)");
            ut(t2, 1, u), z(t2, 5), e2 = E(t2, Ut, null, n3, r2);
          }
          return Et(t2, e2, a2);
        }, loadfile: function(t2) {
          let e2 = ft(t2, 1, null), n2 = ft(t2, 2, null), r2 = k(t2, 3) ? 0 : 3, a2 = ct(t2, e2, n2);
          return Et(t2, a2, r2);
        }, next: bt, pairs: function(t2) {
          return (function(t3, e2, n2, r2) {
            return et(t3, 1), st(t3, 1, e2) === l ? (S(t3, r2), C(t3, 1), n2 ? I(t3, 0) : M(t3)) : (C(t3, 1), p(t3, 1, 3)), 3;
          })(t2, At("__pairs", true), 0, bt);
        }, pcall: function(t2) {
          et(t2, 1), R(t2, 1), b(t2, 1);
          let e2 = m(t2, x(t2) - 2, r, 0, 0, vt);
          return vt(t2, e2, 0);
        }, print: function(t2) {
          let e2 = x(t2);
          A(t2, At("tostring", true));
          for (let n2 = 1; n2 <= e2; n2++) {
            C(t2, -1), C(t2, n2), p(t2, 1, 1);
            let e3 = q(t2, -1);
            if (null === e3) return lt(t2, At("'tostring' must return a string to 'print'"));
            n2 > 1 && gt(At("	")), gt(e3), N(t2, 1);
          }
          return Tt(), 0;
        }, rawequal: function(t2) {
          return et(t2, 1), et(t2, 2), R(t2, D(t2, 1, 2)), 1;
        }, rawget: function(t2) {
          return ut(t2, 1, c), et(t2, 2), z(t2, 2), V(t2, 1), 1;
        }, rawlen: function(t2) {
          let e2 = Q(t2, 1);
          return tt(t2, e2 === c || e2 === i, 1, "table or string expected"), I(t2, B(t2, 1)), 1;
        }, rawset: function(t2) {
          return ut(t2, 1, c), et(t2, 2), et(t2, 3), z(t2, 3), G(t2, 1), 1;
        }, select: function(t2) {
          let e2 = x(t2);
          if (Q(t2, 1) === i && 35 === W(t2, 1)[0]) return I(t2, e2 - 1), 1;
          {
            let n2 = nt(t2, 1);
            return n2 < 0 ? n2 = e2 + n2 : n2 > e2 && (n2 = e2), tt(t2, 1 <= n2, 1, "index out of range"), e2 - n2;
          }
        }, setmetatable: function(t2) {
          let e2 = Q(t2, 2);
          return ut(t2, 1, c), tt(t2, e2 === l || e2 === c, 2, "nil or table expected"), st(t2, 1, At("__metatable", true)) !== l ? lt(t2, At("cannot change a protected metatable")) : (z(t2, 2), X(t2, 1), 1);
        }, tonumber: function(t2) {
          if (Q(t2, 2) <= 0) {
            if (et(t2, 1), Q(t2, 1) === o) return z(t2, 1), 1;
            {
              let e2 = W(t2, 1);
              if (null !== e2 && J(t2, e2) === e2.length + 1) return 1;
            }
          } else {
            let e2 = nt(t2, 2);
            ut(t2, 1, i);
            let n2 = W(t2, 1);
            tt(t2, 2 <= e2 && e2 <= 36, 2, "base out of range");
            let r2 = (function(t3, e3) {
              try {
                t3 = dt(t3);
              } catch (t4) {
                return null;
              }
              let n3 = /^[\t\v\f \n\r]*([+-]?)0*([0-9A-Za-z]+)[\t\v\f \n\r]*$/.exec(t3);
              if (!n3) return null;
              let r3 = parseInt(n3[1] + n3[2], e3);
              return isNaN(r3) ? null : 0 | r3;
            })(n2, e2);
            if (null !== r2) return I(t2, r2), 1;
          }
          return M(t2), 1;
        }, tostring: function(t2) {
          return et(t2, 1), Lt(t2, 1), 1;
        }, type: function(t2) {
          let e2 = Q(t2, 1);
          return tt(t2, e2 !== s, 1, "value expected"), P(t2, $(t2, e2)), 1;
        }, xpcall: function(t2) {
          let e2 = x(t2);
          ut(t2, 2, u), R(t2, 1), C(t2, 1), j(t2, 3, 2);
          let n2 = m(t2, e2 - 2, r, 2, 2, vt);
          return vt(t2, n2, 2);
        } };
        t.exports.luaopen_base = function(t2) {
          return w(t2), pt(t2, Nt, 0), C(t2, -1), H(t2, -2, At("_G")), y(t2, _), H(t2, -2, At("_VERSION")), 1;
        };
      }, function(t, e, n) {
        "use strict";
        const { LUA_OK: r, LUA_TFUNCTION: a, LUA_TSTRING: u, LUA_YIELD: l, lua_Debug: s, lua_checkstack: o, lua_concat: i, lua_error: c, lua_getstack: _, lua_gettop: f, lua_insert: p, lua_isyieldable: L, lua_newthread: h, lua_pop: d, lua_pushboolean: A, lua_pushcclosure: g, lua_pushliteral: T, lua_pushthread: x, lua_pushvalue: b, lua_resume: O, lua_status: k, lua_tothread: v, lua_type: E, lua_upvalueindex: U, lua_xmove: m, lua_yield: N } = n(2), { luaL_argcheck: R, luaL_checktype: S, luaL_newlib: w, luaL_where: I } = n(7), y = function(t2) {
          let e2 = v(t2, 1);
          return R(t2, e2, 1, "thread expected"), e2;
        }, M = function(t2, e2, n2) {
          if (!o(e2, n2)) return T(t2, "too many arguments to resume"), -1;
          if (k(e2) === r && 0 === f(e2)) return T(t2, "cannot resume dead coroutine"), -1;
          m(t2, e2, n2);
          let a2 = O(e2, t2, n2);
          if (a2 === r || a2 === l) {
            let n3 = f(e2);
            return o(t2, n3 + 1) ? (m(e2, t2, n3), n3) : (d(e2, n3), T(t2, "too many results to resume"), -1);
          }
          return m(e2, t2, 1), -1;
        }, P = function(t2) {
          let e2 = v(t2, U(1)), n2 = M(t2, e2, f(t2));
          return n2 < 0 ? (E(t2, -1) === u && (I(t2, 1), p(t2, -2), i(t2, 2)), c(t2)) : n2;
        }, C = function(t2) {
          S(t2, 1, a);
          let e2 = h(t2);
          return b(t2, 1), m(t2, e2, 1), 1;
        }, D = { create: C, isyieldable: function(t2) {
          return A(t2, L(t2)), 1;
        }, resume: function(t2) {
          let e2 = y(t2), n2 = M(t2, e2, f(t2) - 1);
          return n2 < 0 ? (A(t2, 0), p(t2, -2), 2) : (A(t2, 1), p(t2, -(n2 + 1)), n2 + 1);
        }, running: function(t2) {
          return A(t2, x(t2)), 2;
        }, status: function(t2) {
          let e2 = y(t2);
          if (t2 === e2) T(t2, "running");
          else switch (k(e2)) {
            case l:
              T(t2, "suspended");
              break;
            case r: {
              let n2 = new s();
              _(e2, 0, n2) > 0 ? T(t2, "normal") : 0 === f(e2) ? T(t2, "dead") : T(t2, "suspended");
              break;
            }
            default:
              T(t2, "dead");
          }
          return 1;
        }, wrap: function(t2) {
          return C(t2), g(t2, P, 1), 1;
        }, yield: function(t2) {
          return N(t2, f(t2));
        } };
        t.exports.luaopen_coroutine = function(t2) {
          return w(t2, D), 1;
        };
      }, function(t, e, n) {
        "use strict";
        const { LUA_MAXINTEGER: r } = n(3), { LUA_OPEQ: a, LUA_OPLT: u, LUA_TFUNCTION: l, LUA_TNIL: s, LUA_TTABLE: o, lua_call: i, lua_checkstack: c, lua_compare: _, lua_createtable: f, lua_geti: p, lua_getmetatable: L, lua_gettop: h, lua_insert: d, lua_isnil: A, lua_isnoneornil: g, lua_isstring: T, lua_pop: x, lua_pushinteger: b, lua_pushnil: O, lua_pushstring: k, lua_pushvalue: v, lua_rawget: E, lua_setfield: U, lua_seti: m, lua_settop: N, lua_toboolean: R, lua_type: S } = n(2), { luaL_Buffer: w, luaL_addlstring: I, luaL_addvalue: y, luaL_argcheck: M, luaL_buffinit: P, luaL_checkinteger: C, luaL_checktype: D, luaL_error: V, luaL_len: B, luaL_newlib: G, luaL_opt: K, luaL_optinteger: F, luaL_optlstring: j, luaL_pushresult: H, luaL_typename: X } = n(7), z = n(17), { to_luastring: Y } = n(5), J = function(t2, e2, n2) {
          return k(t2, e2), E(t2, -n2) !== s;
        }, Z = function(t2, e2, n2) {
          if (S(t2, e2) !== o) {
            let r2 = 1;
            !L(t2, e2) || 1 & n2 && !J(t2, Y("__index", true), ++r2) || 2 & n2 && !J(t2, Y("__newindex", true), ++r2) || 4 & n2 && !J(t2, Y("__len", true), ++r2) ? D(t2, e2, o) : x(t2, r2);
          }
        }, q = function(t2, e2, n2) {
          return Z(t2, e2, 4 | n2), B(t2, e2);
        }, W = function(t2, e2, n2) {
          p(t2, 1, n2), T(t2, -1) || V(t2, Y("invalid value (%s) at index %d in table for 'concat'"), X(t2, -1), n2), y(e2);
        }, Q = function(t2, e2, n2) {
          m(t2, 1, e2), m(t2, 1, n2);
        }, $ = function(t2, e2, n2) {
          if (A(t2, 2)) return _(t2, e2, n2, u);
          {
            v(t2, 2), v(t2, e2 - 1), v(t2, n2 - 2), i(t2, 2, 1);
            let r2 = R(t2, -1);
            return x(t2, 1), r2;
          }
        }, tt = function(t2, e2, n2) {
          let r2 = e2, a2 = n2 - 1;
          for (; ; ) {
            for (; p(t2, 1, ++r2), $(t2, -1, -2); ) r2 == n2 - 1 && V(t2, Y("invalid order function for sorting")), x(t2, 1);
            for (; p(t2, 1, --a2), $(t2, -3, -1); ) a2 < r2 && V(t2, Y("invalid order function for sorting")), x(t2, 1);
            if (a2 < r2) return x(t2, 1), Q(t2, n2 - 1, r2), r2;
            Q(t2, r2, a2);
          }
        }, et = function(t2, e2, n2) {
          let r2 = Math.floor((e2 - t2) / 4), a2 = n2 % (2 * r2) + (t2 + r2);
          return z.lua_assert(t2 + r2 <= a2 && a2 <= e2 - r2), a2;
        }, nt = function(t2, e2, n2, r2) {
          for (; e2 < n2; ) {
            if (p(t2, 1, e2), p(t2, 1, n2), $(t2, -1, -2) ? Q(t2, e2, n2) : x(t2, 2), n2 - e2 == 1) return;
            let a2, u2;
            if (a2 = n2 - e2 < 100 || 0 === r2 ? Math.floor((e2 + n2) / 2) : et(e2, n2, r2), p(t2, 1, a2), p(t2, 1, e2), $(t2, -2, -1) ? Q(t2, a2, e2) : (x(t2, 1), p(t2, 1, n2), $(t2, -1, -2) ? Q(t2, a2, n2) : x(t2, 2)), n2 - e2 == 2) return;
            p(t2, 1, a2), v(t2, -1), p(t2, 1, n2 - 1), Q(t2, a2, n2 - 1), (a2 = tt(t2, e2, n2)) - e2 < n2 - a2 ? (nt(t2, e2, a2 - 1, r2), u2 = a2 - e2, e2 = a2 + 1) : (nt(t2, a2 + 1, n2, r2), u2 = n2 - a2, n2 = a2 - 1), (n2 - e2) / 128 > u2 && (r2 = Math.floor(4294967296 * Math.random()));
          }
        }, rt = { concat: function(t2) {
          let e2 = q(t2, 1, 1), n2 = j(t2, 2, ""), r2 = n2.length, a2 = F(t2, 3, 1);
          e2 = F(t2, 4, e2);
          let u2 = new w();
          for (P(t2, u2); a2 < e2; a2++) W(t2, u2, a2), I(u2, n2, r2);
          return a2 === e2 && W(t2, u2, a2), H(u2), 1;
        }, insert: function(t2) {
          let e2, n2 = q(t2, 1, 3) + 1;
          switch (h(t2)) {
            case 2:
              e2 = n2;
              break;
            case 3:
              e2 = C(t2, 2), M(t2, 1 <= e2 && e2 <= n2, 2, "position out of bounds");
              for (let r2 = n2; r2 > e2; r2--) p(t2, 1, r2 - 1), m(t2, 1, r2);
              break;
            default:
              return V(t2, "wrong number of arguments to 'insert'");
          }
          return m(t2, 1, e2), 0;
        }, move: function(t2) {
          let e2 = C(t2, 2), n2 = C(t2, 3), u2 = C(t2, 4), l2 = g(t2, 5) ? 1 : 5;
          if (Z(t2, 1, 1), Z(t2, l2, 2), n2 >= e2) {
            M(t2, e2 > 0 || n2 < r + e2, 3, "too many elements to move");
            let s2 = n2 - e2 + 1;
            if (M(t2, u2 <= r - s2 + 1, 4, "destination wrap around"), u2 > n2 || u2 <= e2 || 1 !== l2 && 1 !== _(t2, 1, l2, a)) for (let n3 = 0; n3 < s2; n3++) p(t2, 1, e2 + n3), m(t2, l2, u2 + n3);
            else for (let n3 = s2 - 1; n3 >= 0; n3--) p(t2, 1, e2 + n3), m(t2, l2, u2 + n3);
          }
          return v(t2, l2), 1;
        }, pack: function(t2) {
          let e2 = h(t2);
          f(t2, e2, 1), d(t2, 1);
          for (let n2 = e2; n2 >= 1; n2--) m(t2, 1, n2);
          return b(t2, e2), U(t2, 1, Y("n")), 1;
        }, remove: function(t2) {
          let e2 = q(t2, 1, 3), n2 = F(t2, 2, e2);
          for (n2 !== e2 && M(t2, 1 <= n2 && n2 <= e2 + 1, 1, "position out of bounds"), p(t2, 1, n2); n2 < e2; n2++) p(t2, 1, n2 + 1), m(t2, 1, n2);
          return O(t2), m(t2, 1, n2), 1;
        }, sort: function(t2) {
          let e2 = q(t2, 1, 3);
          return e2 > 1 && (M(t2, e2 < r, 1, "array too big"), g(t2, 2) || D(t2, 2, l), N(t2, 2), nt(t2, 1, e2, 0)), 0;
        }, unpack: function(t2) {
          let e2 = F(t2, 2, 1), n2 = K(t2, C, 3, B(t2, 1));
          if (e2 > n2) return 0;
          let r2 = n2 - e2;
          if (r2 >= Number.MAX_SAFE_INTEGER || !c(t2, ++r2)) return V(t2, Y("too many results to unpack"));
          for (; e2 < n2; e2++) p(t2, 1, e2);
          return p(t2, 1, n2), r2;
        } };
        t.exports.luaopen_table = function(t2) {
          return G(t2, rt), 1;
        };
      }, function(t, e, n) {
        "use strict";
        const { LUA_TNIL: r, LUA_TTABLE: a, lua_close: u, lua_createtable: l, lua_getfield: s, lua_isboolean: o, lua_isnoneornil: i, lua_pop: c, lua_pushboolean: _, lua_pushfstring: f, lua_pushinteger: p, lua_pushliteral: L, lua_pushnil: h, lua_pushnumber: d, lua_pushstring: A, lua_setfield: g, lua_settop: T, lua_toboolean: x, lua_tointegerx: b } = n(2), { luaL_Buffer: O, luaL_addchar: k, luaL_addstring: v, luaL_argerror: E, luaL_buffinit: U, luaL_checkinteger: m, luaL_checkstring: N, luaL_checktype: R, luaL_error: S, luaL_execresult: w, luaL_fileresult: I, luaL_newlib: y, luaL_optinteger: M, luaL_optlstring: P, luaL_optstring: C, luaL_pushresult: D } = n(7), { luastring_eq: V, to_jsstring: B, to_luastring: G } = n(5), K = G("aAbBcCdDeFhHIjklmMnpPrRStTuUwWxXyYzZ%"), F = function(t2, e2, n2) {
          p(t2, n2), g(t2, -2, G(e2, true));
        }, j = function(t2, e2, n2) {
          F(t2, "sec", n2 ? e2.getUTCSeconds() : e2.getSeconds()), F(t2, "min", n2 ? e2.getUTCMinutes() : e2.getMinutes()), F(t2, "hour", n2 ? e2.getUTCHours() : e2.getHours()), F(t2, "day", n2 ? e2.getUTCDate() : e2.getDate()), F(t2, "month", (n2 ? e2.getUTCMonth() : e2.getMonth()) + 1), F(t2, "year", n2 ? e2.getUTCFullYear() : e2.getFullYear()), F(t2, "wday", (n2 ? e2.getUTCDay() : e2.getDay()) + 1), F(t2, "yday", Math.floor((e2 - new Date(e2.getFullYear(), 0, 0)) / 864e5));
        }, H = Number.MAX_SAFE_INTEGER / 2, X = function(t2, e2, n2, a2) {
          let u2 = s(t2, -1, G(e2, true)), l2 = b(t2, -1);
          if (false === l2) {
            if (u2 !== r) return S(t2, G("field '%s' is not an integer"), e2);
            if (n2 < 0) return S(t2, G("field '%s' missing in date table"), e2);
            l2 = n2;
          } else {
            if (!(-H <= l2 && l2 <= H)) return S(t2, G("field '%s' is out-of-bound"), e2);
            l2 -= a2;
          }
          return c(t2, 1), l2;
        }, z = { days: ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"].map((t2) => G(t2)), shortDays: ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"].map((t2) => G(t2)), months: ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"].map((t2) => G(t2)), shortMonths: ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"].map((t2) => G(t2)), AM: G("AM"), PM: G("PM"), am: G("am"), pm: G("pm"), formats: { c: G("%a %b %e %H:%M:%S %Y"), D: G("%m/%d/%y"), F: G("%Y-%m-%d"), R: G("%H:%M"), r: G("%I:%M:%S %p"), T: G("%H:%M:%S"), X: G("%T"), x: G("%D") } }, Y = function(t2, e2) {
          let n2 = t2.getDay();
          "monday" === e2 && (0 === n2 ? n2 = 6 : n2--);
          let r2 = (t2 - new Date(t2.getFullYear(), 0, 1)) / 864e5;
          return Math.floor((r2 + 7 - n2) / 7);
        }, J = function(t2, e2, n2) {
          e2 < 10 && k(t2, n2), v(t2, G(String(e2)));
        }, Z = function(t2, e2, n2, r2) {
          let a2 = 0;
          for (; a2 < n2.length; ) if (37 !== n2[a2]) k(e2, n2[a2++]);
          else {
            let u2 = q(t2, n2, ++a2);
            switch (n2[a2]) {
              case 37:
                k(e2, 37);
                break;
              case 65:
                v(e2, z.days[r2.getDay()]);
                break;
              case 66:
                v(e2, z.months[r2.getMonth()]);
                break;
              case 67:
                J(e2, Math.floor(r2.getFullYear() / 100), 48);
                break;
              case 68:
                Z(t2, e2, z.formats.D, r2);
                break;
              case 70:
                Z(t2, e2, z.formats.F, r2);
                break;
              case 72:
                J(e2, r2.getHours(), 48);
                break;
              case 73:
                J(e2, (r2.getHours() + 11) % 12 + 1, 48);
                break;
              case 77:
                J(e2, r2.getMinutes(), 48);
                break;
              case 80:
                v(e2, r2.getHours() < 12 ? z.am : z.pm);
                break;
              case 82:
                Z(t2, e2, z.formats.R, r2);
                break;
              case 83:
                J(e2, r2.getSeconds(), 48);
                break;
              case 84:
                Z(t2, e2, z.formats.T, r2);
                break;
              case 85:
                J(e2, Y(r2, "sunday"), 48);
                break;
              case 87:
                J(e2, Y(r2, "monday"), 48);
                break;
              case 88:
                Z(t2, e2, z.formats.X, r2);
                break;
              case 89:
                v(e2, G(String(r2.getFullYear())));
                break;
              case 90: {
                let t3 = r2.toString().match(/\(([\w\s]+)\)/);
                t3 && v(e2, G(t3[1]));
                break;
              }
              case 97:
                v(e2, z.shortDays[r2.getDay()]);
                break;
              case 98:
              case 104:
                v(e2, z.shortMonths[r2.getMonth()]);
                break;
              case 99:
                Z(t2, e2, z.formats.c, r2);
                break;
              case 100:
                J(e2, r2.getDate(), 48);
                break;
              case 101:
                J(e2, r2.getDate(), 32);
                break;
              case 106: {
                let t3 = Math.floor((r2 - new Date(r2.getFullYear(), 0, 1)) / 864e5);
                t3 < 100 && (t3 < 10 && k(e2, 48), k(e2, 48)), v(e2, G(String(t3)));
                break;
              }
              case 107:
                J(e2, r2.getHours(), 32);
                break;
              case 108:
                J(e2, (r2.getHours() + 11) % 12 + 1, 32);
                break;
              case 109:
                J(e2, r2.getMonth() + 1, 48);
                break;
              case 110:
                k(e2, 10);
                break;
              case 112:
                v(e2, r2.getHours() < 12 ? z.AM : z.PM);
                break;
              case 114:
                Z(t2, e2, z.formats.r, r2);
                break;
              case 115:
                v(e2, G(String(Math.floor(r2 / 1e3))));
                break;
              case 116:
                k(e2, 8);
                break;
              case 117: {
                let t3 = r2.getDay();
                v(e2, G(String(0 === t3 ? 7 : t3)));
                break;
              }
              case 119:
                v(e2, G(String(r2.getDay())));
                break;
              case 120:
                Z(t2, e2, z.formats.x, r2);
                break;
              case 121:
                J(e2, r2.getFullYear() % 100, 48);
                break;
              case 122: {
                let t3 = r2.getTimezoneOffset();
                t3 > 0 ? k(e2, 45) : (t3 = -t3, k(e2, 43)), J(e2, Math.floor(t3 / 60), 48), J(e2, t3 % 60, 48);
                break;
              }
            }
            a2 += u2;
          }
        }, q = function(t2, e2, n2) {
          let r2 = K, a2 = 0, u2 = 1;
          for (; a2 < r2.length && u2 <= e2.length - n2; a2 += u2) if (r2[a2] === "|".charCodeAt(0)) u2++;
          else if (V(e2.subarray(n2, n2 + u2), r2.subarray(a2, a2 + u2))) return u2;
          E(t2, 1, f(t2, G("invalid conversion specifier '%%%s'"), e2));
        }, W = function(t2, e2) {
          return m(t2, e2);
        }, Q = { date: function(t2) {
          let e2 = P(t2, 1, "%c"), n2 = i(t2, 2) ? /* @__PURE__ */ new Date() : new Date(1e3 * W(t2, 2)), r2 = false, a2 = 0;
          if (e2[a2] === "!".charCodeAt(0) && (r2 = true, a2++), e2[a2] === "*".charCodeAt(0) && e2[a2 + 1] === "t".charCodeAt(0)) l(t2, 0, 9), j(t2, n2, r2);
          else {
            new Uint8Array(4)[0] = "%".charCodeAt(0);
            let r3 = new O();
            U(t2, r3), Z(t2, r3, e2, n2), D(r3);
          }
          return 1;
        }, difftime: function(t2) {
          let e2 = W(t2, 1), n2 = W(t2, 2);
          return d(t2, e2 - n2), 1;
        }, time: function(t2) {
          let e2;
          return i(t2, 1) ? e2 = /* @__PURE__ */ new Date() : (R(t2, 1, a), T(t2, 1), e2 = new Date(X(t2, "year", -1, 0), X(t2, "month", -1, 1), X(t2, "day", -1, 0), X(t2, "hour", 12, 0), X(t2, "min", 0, 0), X(t2, "sec", 0, 0)), j(t2, e2)), p(t2, Math.floor(e2 / 1e3)), 1;
        }, clock: function(t2) {
          return d(t2, performance.now() / 1e3), 1;
        } };
        t.exports.luaopen_os = function(t2) {
          return y(t2, Q), 1;
        };
      }, function(t, e, n) {
        "use strict";
        const { sprintf: r } = n(38), { LUA_INTEGER_FMT: a, LUA_INTEGER_FRMLEN: u, LUA_MININTEGER: l, LUA_NUMBER_FMT: s, LUA_NUMBER_FRMLEN: o, frexp: i, lua_getlocaledecpoint: c } = n(3), { LUA_TBOOLEAN: _, LUA_TFUNCTION: f, LUA_TNIL: p, LUA_TNUMBER: L, LUA_TSTRING: h, LUA_TTABLE: d, lua_call: A, lua_createtable: g, lua_dump: T, lua_gettable: x, lua_gettop: b, lua_isinteger: O, lua_isstring: k, lua_pop: v, lua_pushcclosure: E, lua_pushinteger: U, lua_pushlightuserdata: m, lua_pushliteral: N, lua_pushlstring: R, lua_pushnil: S, lua_pushnumber: w, lua_pushstring: I, lua_pushvalue: y, lua_remove: M, lua_setfield: P, lua_setmetatable: C, lua_settop: D, lua_toboolean: V, lua_tointeger: B, lua_tonumber: G, lua_tostring: K, lua_touserdata: F, lua_type: j, lua_upvalueindex: H } = n(2), { luaL_Buffer: X, luaL_addchar: z, luaL_addlstring: Y, luaL_addsize: J, luaL_addstring: Z, luaL_addvalue: q, luaL_argcheck: W, luaL_argerror: Q, luaL_buffinit: $, luaL_buffinitsize: tt, luaL_checkinteger: et, luaL_checknumber: nt, luaL_checkstack: rt, luaL_checkstring: at, luaL_checktype: ut, luaL_error: lt, luaL_newlib: st, luaL_optinteger: ot, luaL_optstring: it, luaL_prepbuffsize: ct, luaL_pushresult: _t, luaL_pushresultsize: ft, luaL_tolstring: pt, luaL_typename: Lt } = n(7), ht = n(17), { luastring_eq: dt, luastring_indexOf: At, to_jsstring: gt, to_luastring: Tt } = n(5), xt = "%".charCodeAt(0), bt = function(t2) {
          let e2 = At(t2, 0);
          return e2 > -1 ? e2 : t2.length;
        }, Ot = function(t2, e2) {
          return t2 >= 0 ? t2 : 0 - t2 > e2 ? 0 : e2 + t2 + 1;
        }, kt = function(t2, e2, n2, r2) {
          return Y(r2, e2, n2), 0;
        }, vt = o.length + 1, Et = function(t2, e2, n2) {
          let a2 = (function(t3) {
            if (Object.is(t3, 1 / 0)) return Tt("inf");
            if (Object.is(t3, -1 / 0)) return Tt("-inf");
            if (Number.isNaN(t3)) return Tt("nan");
            if (0 === t3) {
              let e3 = r(s + "x0p+0", t3);
              return Object.is(t3, -0) && (e3 = "-" + e3), Tt(e3);
            }
            {
              let e3 = "", n3 = i(t3), a3 = n3[0], u2 = n3[1];
              return a3 < 0 && (e3 += "-", a3 = -a3), e3 += "0x", e3 += (2 * a3).toString(16), e3 += r("p%+d", u2 -= 1), Tt(e3);
            }
          })(n2);
          if (65 === e2[vt]) for (let t3 = 0; t3 < a2.length; t3++) {
            let e3 = a2[t3];
            e3 >= 97 && (a2[t3] = 223 & e3);
          }
          else 97 !== e2[vt] && lt(t2, Tt("modifiers for format '%%a'/'%%A' not implemented"));
          return a2;
        }, Ut = Tt("-+ #0"), mt = (t2) => 97 <= t2 && t2 <= 122 || 65 <= t2 && t2 <= 90, Nt = (t2) => 48 <= t2 && t2 <= 57, Rt = (t2) => 0 <= t2 && t2 <= 31 || 127 === t2, St = (t2) => 33 <= t2 && t2 <= 126, wt = (t2) => 97 <= t2 && t2 <= 122, It = (t2) => 65 <= t2 && t2 <= 90, yt = (t2) => 97 <= t2 && t2 <= 122 || 65 <= t2 && t2 <= 90 || 48 <= t2 && t2 <= 57, Mt = (t2) => St(t2) && !yt(t2), Pt = (t2) => 32 === t2 || t2 >= 9 && t2 <= 13, Ct = (t2) => 48 <= t2 && t2 <= 57 || 65 <= t2 && t2 <= 70 || 97 <= t2 && t2 <= 102, Dt = function(t2, e2, n2) {
          switch (j(t2, n2)) {
            case h: {
              let r2 = K(t2, n2);
              !(function(t3, e3, n3) {
                z(t3, 34);
                let r3 = 0;
                for (; n3--; ) {
                  if (34 === e3[r3] || 92 === e3[r3] || 10 === e3[r3]) z(t3, 92), z(t3, e3[r3]);
                  else if (Rt(e3[r3])) {
                    let n4 = "" + e3[r3];
                    Nt(e3[r3 + 1]) && (n4 = "0".repeat(3 - n4.length) + n4), Z(t3, Tt("\\" + n4));
                  } else z(t3, e3[r3]);
                  r3++;
                }
                z(t3, 34);
              })(e2, r2, r2.length);
              break;
            }
            case L: {
              let s2;
              if (O(t2, n2)) {
                let e3 = B(t2, n2);
                s2 = Tt(r(e3 === l ? "0x%" + u + "x" : a, e3));
              } else {
                let e3 = G(t2, n2);
                (function(t3) {
                  if (At(t3, 46) < 0) {
                    let e4 = c(), n3 = At(t3, e4);
                    n3 && (t3[n3] = 46);
                  }
                })(s2 = Et(t2, Tt(`%${u}a`), e3));
              }
              Z(e2, s2);
              break;
            }
            case p:
            case _:
              pt(t2, n2), q(e2);
              break;
            default:
              Q(t2, n2, Tt("value has no literal form"));
          }
        }, Vt = function(t2, e2, n2, r2) {
          let a2 = n2;
          for (; 0 !== e2[a2] && At(Ut, e2[a2]) >= 0; ) a2++;
          a2 - n2 >= Ut.length && lt(t2, Tt("invalid format (repeated flags)")), Nt(e2[a2]) && a2++, Nt(e2[a2]) && a2++, 46 === e2[a2] && (Nt(e2[++a2]) && a2++, Nt(e2[a2]) && a2++), Nt(e2[a2]) && lt(t2, Tt("invalid format (width or precision too long)")), r2[0] = 37;
          for (let t3 = 0; t3 < a2 - n2 + 1; t3++) r2[t3 + 1] = e2[n2 + t3];
          return a2;
        }, Bt = function(t2, e2) {
          let n2 = t2.length, r2 = e2.length, a2 = t2[n2 - 1];
          for (let a3 = 0; a3 < r2; a3++) t2[a3 + n2 - 1] = e2[a3];
          t2[n2 + r2 - 1] = a2;
        };
        class Gt {
          constructor(t2) {
            this.L = t2, this.islittle = true, this.maxalign = 1;
          }
        }
        const Kt = Nt, Ft = function(t2, e2) {
          if (t2.off >= t2.s.length || !Kt(t2.s[t2.off])) return e2;
          {
            let e3 = 0;
            do {
              e3 = 10 * e3 + (t2.s[t2.off++] - 48);
            } while (t2.off < t2.s.length && Kt(t2.s[t2.off]) && e3 <= 2147483638e-1);
            return e3;
          }
        }, jt = function(t2, e2, n2) {
          let r2 = Ft(e2, n2);
          return (r2 > 16 || r2 <= 0) && lt(t2.L, Tt("integral size (%d) out of limits [1,%d]"), r2, 16), r2;
        }, Ht = function(t2, e2) {
          let n2 = { opt: e2.s[e2.off++], size: 0 };
          switch (n2.opt) {
            case 98:
              return n2.size = 1, n2.opt = 0, n2;
            case 66:
              return n2.size = 1, n2.opt = 1, n2;
            case 104:
              return n2.size = 2, n2.opt = 0, n2;
            case 72:
              return n2.size = 2, n2.opt = 1, n2;
            case 108:
              return n2.size = 4, n2.opt = 0, n2;
            case 76:
              return n2.size = 4, n2.opt = 1, n2;
            case 106:
              return n2.size = 4, n2.opt = 0, n2;
            case 74:
            case 84:
              return n2.size = 4, n2.opt = 1, n2;
            case 102:
              return n2.size = 4, n2.opt = 2, n2;
            case 100:
            case 110:
              return n2.size = 8, n2.opt = 2, n2;
            case 105:
              return n2.size = jt(t2, e2, 4), n2.opt = 0, n2;
            case 73:
              return n2.size = jt(t2, e2, 4), n2.opt = 1, n2;
            case 115:
              return n2.size = jt(t2, e2, 4), n2.opt = 4, n2;
            case 99:
              return n2.size = Ft(e2, -1), -1 === n2.size && lt(t2.L, Tt("missing size for format option 'c'")), n2.opt = 3, n2;
            case 122:
              return n2.opt = 5, n2;
            case 120:
              return n2.size = 1, n2.opt = 6, n2;
            case 88:
              return n2.opt = 7, n2;
            case 32:
              break;
            case 60:
              t2.islittle = true;
              break;
            case 62:
              t2.islittle = false;
              break;
            case 61:
              t2.islittle = true;
              break;
            case 33:
              t2.maxalign = jt(t2, e2, 8);
              break;
            default:
              lt(t2.L, Tt("invalid format option '%c'"), n2.opt);
          }
          return n2.opt = 8, n2;
        }, Xt = function(t2, e2, n2) {
          let r2 = { opt: NaN, size: NaN, ntoalign: NaN }, a2 = Ht(t2, n2);
          r2.size = a2.size, r2.opt = a2.opt;
          let u2 = r2.size;
          if (7 === r2.opt) if (n2.off >= n2.s.length || 0 === n2.s[n2.off]) Q(t2.L, 1, Tt("invalid next option for option 'X'"));
          else {
            let e3 = Ht(t2, n2);
            u2 = e3.size, 3 !== (e3 = e3.opt) && 0 !== u2 || Q(t2.L, 1, Tt("invalid next option for option 'X'"));
          }
          return u2 <= 1 || 3 === r2.opt ? r2.ntoalign = 0 : (u2 > t2.maxalign && (u2 = t2.maxalign), 0 != (u2 & u2 - 1) && Q(t2.L, 1, Tt("format asks for alignment not power of 2")), r2.ntoalign = u2 - (e2 & u2 - 1) & u2 - 1), r2;
        }, zt = function(t2, e2, n2, r2, a2) {
          let u2 = ct(t2, r2);
          u2[n2 ? 0 : r2 - 1] = 255 & e2;
          for (let t3 = 1; t3 < r2; t3++) e2 >>= 8, u2[n2 ? t3 : r2 - 1 - t3] = 255 & e2;
          if (a2 && r2 > 4) for (let t3 = 4; t3 < r2; t3++) u2[n2 ? t3 : r2 - 1 - t3] = 255;
          J(t2, r2);
        }, Yt = function(t2, e2, n2, r2, a2) {
          let u2 = 0, l2 = r2 <= 4 ? r2 : 4;
          for (let t3 = l2 - 1; t3 >= 0; t3--) u2 <<= 8, u2 |= e2[n2 ? t3 : r2 - 1 - t3];
          if (r2 < 4) {
            if (a2) {
              let t3 = 1 << 8 * r2 - 1;
              u2 = (u2 ^ t3) - t3;
            }
          } else if (r2 > 4) {
            let s2 = !a2 || u2 >= 0 ? 0 : 255;
            for (let a3 = l2; a3 < r2; a3++) e2[n2 ? a3 : r2 - 1 - a3] !== s2 && lt(t2, Tt("%d-byte integer does not fit into Lua Integer"), r2);
          }
          return u2;
        }, Jt = function(t2, e2, n2, r2) {
          ht.lua_assert(e2.length >= r2);
          let a2 = new DataView(new ArrayBuffer(r2));
          for (let t3 = 0; t3 < r2; t3++) a2.setUint8(t3, e2[t3], n2);
          return 4 == r2 ? a2.getFloat32(0, n2) : a2.getFloat64(0, n2);
        }, Zt = Tt("^$*+?.([%-");
        class qt {
          constructor(t2) {
            this.src = null, this.src_init = null, this.src_end = null, this.p = null, this.p_end = null, this.L = t2, this.matchdepth = NaN, this.level = NaN, this.capture = [];
          }
        }
        const Wt = function(t2, e2) {
          switch (t2.p[e2++]) {
            case xt:
              return e2 === t2.p_end && lt(t2.L, Tt("malformed pattern (ends with '%%')")), e2 + 1;
            case 91:
              94 === t2.p[e2] && e2++;
              do {
                e2 === t2.p_end && lt(t2.L, Tt("malformed pattern (missing ']')")), t2.p[e2++] === xt && e2 < t2.p_end && e2++;
              } while (93 !== t2.p[e2]);
              return e2 + 1;
            default:
              return e2;
          }
        }, Qt = function(t2, e2) {
          switch (e2) {
            case 97:
              return mt(t2);
            case 65:
              return !mt(t2);
            case 99:
              return Rt(t2);
            case 67:
              return !Rt(t2);
            case 100:
              return Nt(t2);
            case 68:
              return !Nt(t2);
            case 103:
              return St(t2);
            case 71:
              return !St(t2);
            case 108:
              return wt(t2);
            case 76:
              return !wt(t2);
            case 112:
              return Mt(t2);
            case 80:
              return !Mt(t2);
            case 115:
              return Pt(t2);
            case 83:
              return !Pt(t2);
            case 117:
              return It(t2);
            case 85:
              return !It(t2);
            case 119:
              return yt(t2);
            case 87:
              return !yt(t2);
            case 120:
              return Ct(t2);
            case 88:
              return !Ct(t2);
            case 122:
              return 0 === t2;
            case 90:
              return 0 !== t2;
            default:
              return e2 === t2;
          }
        }, $t = function(t2, e2, n2, r2) {
          let a2 = true;
          for (94 === t2.p[n2 + 1] && (a2 = false, n2++); ++n2 < r2; ) if (t2.p[n2] === xt) {
            if (n2++, Qt(e2, t2.p[n2])) return a2;
          } else if (45 === t2.p[n2 + 1] && n2 + 2 < r2) {
            if (n2 += 2, t2.p[n2 - 2] <= e2 && e2 <= t2.p[n2]) return a2;
          } else if (t2.p[n2] === e2) return a2;
          return !a2;
        }, te = function(t2, e2, n2, r2) {
          if (e2 >= t2.src_end) return false;
          {
            let a2 = t2.src[e2];
            switch (t2.p[n2]) {
              case 46:
                return true;
              case xt:
                return Qt(a2, t2.p[n2 + 1]);
              case 91:
                return $t(t2, a2, n2, r2 - 1);
              default:
                return t2.p[n2] === a2;
            }
          }
        }, ee = function(t2, e2, n2) {
          if (n2 >= t2.p_end - 1 && lt(t2.L, Tt("malformed pattern (missing arguments to '%%b'")), t2.src[e2] !== t2.p[n2]) return null;
          {
            let r2 = t2.p[n2], a2 = t2.p[n2 + 1], u2 = 1;
            for (; ++e2 < t2.src_end; ) if (t2.src[e2] === a2) {
              if (0 == --u2) return e2 + 1;
            } else t2.src[e2] === r2 && u2++;
          }
          return null;
        }, ne = function(t2, e2, n2, r2) {
          let a2 = 0;
          for (; te(t2, e2 + a2, n2, r2); ) a2++;
          for (; a2 >= 0; ) {
            let n3 = se(t2, e2 + a2, r2 + 1);
            if (n3) return n3;
            a2--;
          }
          return null;
        }, re = function(t2, e2, n2, r2) {
          for (; ; ) {
            let a2 = se(t2, e2, r2 + 1);
            if (null !== a2) return a2;
            if (!te(t2, e2, n2, r2)) return null;
            e2++;
          }
        }, ae = function(t2, e2, n2, r2) {
          let a2, u2 = t2.level;
          return u2 >= 32 && lt(t2.L, Tt("too many captures")), t2.capture[u2] = t2.capture[u2] ? t2.capture[u2] : {}, t2.capture[u2].init = e2, t2.capture[u2].len = r2, t2.level = u2 + 1, null === (a2 = se(t2, e2, n2)) && t2.level--, a2;
        }, ue = function(t2, e2, n2) {
          let r2, a2 = (function(t3) {
            let e3 = t3.level;
            for (e3--; e3 >= 0; e3--) if (-1 === t3.capture[e3].len) return e3;
            return lt(t3.L, Tt("invalid pattern capture"));
          })(t2);
          return t2.capture[a2].len = e2 - t2.capture[a2].init, null === (r2 = se(t2, e2, n2)) && (t2.capture[a2].len = -1), r2;
        }, le = function(t2, e2, n2) {
          n2 = (function(t3, e3) {
            return (e3 -= 49) < 0 || e3 >= t3.level || -1 === t3.capture[e3].len ? lt(t3.L, Tt("invalid capture index %%%d"), e3 + 1) : e3;
          })(t2, n2);
          let r2 = t2.capture[n2].len;
          return t2.src_end - e2 >= r2 && (function(t3, e3, n3, r3, a2) {
            return dt(t3.subarray(e3, e3 + a2), n3.subarray(r3, r3 + a2));
          })(t2.src, t2.capture[n2].init, t2.src, e2, r2) ? e2 + r2 : null;
        }, se = function(t2, e2, n2) {
          let r2 = false, a2 = true;
          for (0 == t2.matchdepth-- && lt(t2.L, Tt("pattern too complex")); a2 || r2; ) if (a2 = false, n2 !== t2.p_end) switch (r2 ? void 0 : t2.p[n2]) {
            case 40:
              e2 = 41 === t2.p[n2 + 1] ? ae(t2, e2, n2 + 2, -2) : ae(t2, e2, n2 + 1, -1);
              break;
            case 41:
              e2 = ue(t2, e2, n2 + 1);
              break;
            case 36:
              if (n2 + 1 !== t2.p_end) {
                r2 = true;
                break;
              }
              e2 = t2.src.length - e2 == 0 ? e2 : null;
              break;
            case xt:
              switch (t2.p[n2 + 1]) {
                case 98:
                  null !== (e2 = ee(t2, e2, n2 + 2)) && (n2 += 4, a2 = true);
                  break;
                case 102: {
                  n2 += 2, 91 !== t2.p[n2] && lt(t2.L, Tt("missing '[' after '%%f' in pattern"));
                  let r3 = Wt(t2, n2), u2 = e2 === t2.src_init ? 0 : t2.src[e2 - 1];
                  if (!$t(t2, u2, n2, r3 - 1) && $t(t2, e2 === t2.src_end ? 0 : t2.src[e2], n2, r3 - 1)) {
                    n2 = r3, a2 = true;
                    break;
                  }
                  e2 = null;
                  break;
                }
                case 48:
                case 49:
                case 50:
                case 51:
                case 52:
                case 53:
                case 54:
                case 55:
                case 56:
                case 57:
                  null !== (e2 = le(t2, e2, t2.p[n2 + 1])) && (n2 += 2, a2 = true);
                  break;
                default:
                  r2 = true;
              }
              break;
            default: {
              r2 = false;
              let u2 = Wt(t2, n2);
              if (te(t2, e2, n2, u2)) switch (t2.p[u2]) {
                case 63: {
                  let r3;
                  null !== (r3 = se(t2, e2 + 1, u2 + 1)) ? e2 = r3 : (n2 = u2 + 1, a2 = true);
                  break;
                }
                case 43:
                  e2++;
                case 42:
                  e2 = ne(t2, e2, n2, u2);
                  break;
                case 45:
                  e2 = re(t2, e2, n2, u2);
                  break;
                default:
                  e2++, n2 = u2, a2 = true;
              }
              else {
                if (42 === t2.p[u2] || 63 === t2.p[u2] || 45 === t2.p[u2]) {
                  n2 = u2 + 1, a2 = true;
                  break;
                }
                e2 = null;
              }
              break;
            }
          }
          return t2.matchdepth++, e2;
        }, oe = function(t2, e2, n2, r2) {
          if (e2 >= t2.level) 0 === e2 ? R(t2.L, t2.src.subarray(n2, r2), r2 - n2) : lt(t2.L, Tt("invalid capture index %%%d"), e2 + 1);
          else {
            let n3 = t2.capture[e2].len;
            -1 === n3 && lt(t2.L, Tt("unfinished capture")), -2 === n3 ? U(t2.L, t2.capture[e2].init - t2.src_init + 1) : R(t2.L, t2.src.subarray(t2.capture[e2].init), n3);
          }
        }, ie = function(t2, e2, n2) {
          let r2 = 0 === t2.level && t2.src.subarray(e2) ? 1 : t2.level;
          rt(t2.L, r2, "too many captures");
          for (let a2 = 0; a2 < r2; a2++) oe(t2, a2, e2, n2);
          return r2;
        }, ce = function(t2, e2, n2, r2, a2, u2) {
          t2.L = e2, t2.matchdepth = 200, t2.src = n2, t2.src_init = 0, t2.src_end = r2, t2.p = a2, t2.p_end = u2;
        }, _e = function(t2) {
          t2.level = 0, ht.lua_assert(200 === t2.matchdepth);
        }, fe = function(t2, e2) {
          let n2 = at(t2, 1), r2 = at(t2, 2), a2 = n2.length, u2 = r2.length, l2 = Ot(ot(t2, 3, 1), a2);
          if (l2 < 1) l2 = 1;
          else if (l2 > a2 + 1) return S(t2), 1;
          if (e2 && (V(t2, 4) || (function(t3, e3) {
            for (let n3 = 0; n3 < e3; n3++) if (-1 !== At(Zt, t3[n3])) return false;
            return true;
          })(r2, u2))) {
            let e3 = (function(t3, e4, n3) {
              var r3 = n3 >>> 0, a3 = e4.length;
              if (0 === a3) return r3;
              for (; -1 !== (r3 = t3.indexOf(e4[0], r3)); r3++) if (dt(t3.subarray(r3, r3 + a3), e4)) return r3;
              return -1;
            })(n2.subarray(l2 - 1), r2, 0);
            if (e3 > -1) return U(t2, l2 + e3), U(t2, l2 + e3 + u2 - 1), 2;
          } else {
            let s2 = new qt(t2), o2 = l2 - 1, i2 = 94 === r2[0];
            i2 && (r2 = r2.subarray(1), u2--), ce(s2, t2, n2, a2, r2, u2);
            do {
              let n3;
              if (_e(s2), null !== (n3 = se(s2, o2, 0))) return e2 ? (U(t2, o2 + 1), U(t2, n3), ie(s2, null, 0) + 2) : ie(s2, o2, n3);
            } while (o2++ < s2.src_end && !i2);
          }
          return S(t2), 1;
        };
        const pe = function(t2) {
          let e2 = F(t2, H(3));
          e2.ms.L = t2;
          for (let t3 = e2.src; t3 <= e2.ms.src_end; t3++) {
            let n2;
            if (_e(e2.ms), null !== (n2 = se(e2.ms, t3, e2.p)) && n2 !== e2.lastmatch) return e2.src = e2.lastmatch = n2, ie(e2.ms, t3, n2);
          }
          return 0;
        }, Le = function(t2, e2, n2, r2, a2) {
          let u2 = t2.L;
          switch (a2) {
            case f: {
              y(u2, 3);
              let e3 = ie(t2, n2, r2);
              A(u2, e3, 1);
              break;
            }
            case d:
              oe(t2, 0, n2, r2), x(u2, 3);
              break;
            default:
              return void (function(t3, e3, n3, r3) {
                let a3 = t3.L, u3 = K(a3, 3), l2 = u3.length;
                for (let s2 = 0; s2 < l2; s2++) u3[s2] !== xt ? z(e3, u3[s2]) : Nt(u3[++s2]) ? 48 === u3[s2] ? Y(e3, t3.src.subarray(n3, r3), r3 - n3) : (oe(t3, u3[s2] - 49, n3, r3), pt(a3, -1), M(a3, -2), q(e3)) : (u3[s2] !== xt && lt(a3, Tt("invalid use of '%c' in replacement string"), xt), z(e3, u3[s2]));
              })(t2, e2, n2, r2);
          }
          V(u2, -1) ? k(u2, -1) || lt(u2, Tt("invalid replacement value (a %s)"), Lt(u2, -1)) : (v(u2, 1), R(u2, t2.src.subarray(n2, r2), r2 - n2)), q(e2);
        }, he = { byte: function(t2) {
          let e2 = at(t2, 1), n2 = e2.length, r2 = Ot(ot(t2, 2, 1), n2), a2 = Ot(ot(t2, 3, r2), n2);
          if (r2 < 1 && (r2 = 1), a2 > n2 && (a2 = n2), r2 > a2) return 0;
          if (a2 - r2 >= Number.MAX_SAFE_INTEGER) return lt(t2, "string slice too long");
          let u2 = a2 - r2 + 1;
          rt(t2, u2, "string slice too long");
          for (let n3 = 0; n3 < u2; n3++) U(t2, e2[r2 + n3 - 1]);
          return u2;
        }, char: function(t2) {
          let e2 = b(t2), n2 = new X(), r2 = tt(t2, n2, e2);
          for (let n3 = 1; n3 <= e2; n3++) {
            let e3 = et(t2, n3);
            W(t2, e3 >= 0 && e3 <= 255, "value out of range"), r2[n3 - 1] = e3;
          }
          return ft(n2, e2), 1;
        }, dump: function(t2) {
          let e2 = new X(), n2 = V(t2, 2);
          return ut(t2, 1, f), D(t2, 1), $(t2, e2), 0 !== T(t2, kt, e2, n2) ? lt(t2, Tt("unable to dump given function")) : (_t(e2), 1);
        }, find: function(t2) {
          return fe(t2, 1);
        }, format: function(t2) {
          let e2 = b(t2), n2 = 1, a2 = at(t2, n2), l2 = 0, s2 = new X();
          for ($(t2, s2); l2 < a2.length; ) if (a2[l2] !== xt) z(s2, a2[l2++]);
          else if (a2[++l2] === xt) z(s2, a2[l2++]);
          else {
            let o2 = [];
            switch (++n2 > e2 && Q(t2, n2, Tt("no value")), l2 = Vt(t2, a2, l2, o2), String.fromCharCode(a2[l2++])) {
              case "c":
                z(s2, et(t2, n2));
                break;
              case "d":
              case "i":
              case "o":
              case "u":
              case "x":
              case "X": {
                let e3 = et(t2, n2);
                Bt(o2, Tt(u, true)), Z(s2, Tt(r(String.fromCharCode(...o2), e3)));
                break;
              }
              case "a":
              case "A":
                Bt(o2, Tt(u, true)), Z(s2, Et(t2, o2, nt(t2, n2)));
                break;
              case "e":
              case "E":
              case "f":
              case "g":
              case "G": {
                let e3 = nt(t2, n2);
                Bt(o2, Tt(u, true)), Z(s2, Tt(r(String.fromCharCode(...o2), e3)));
                break;
              }
              case "q":
                Dt(t2, s2, n2);
                break;
              case "s": {
                let e3 = pt(t2, n2);
                o2.length <= 2 || 0 === o2[2] ? q(s2) : (W(t2, e3.length === bt(e3), n2, "string contains zeros"), At(o2, 46) < 0 && e3.length >= 100 ? q(s2) : (Z(s2, Tt(r(String.fromCharCode(...o2), gt(e3)))), v(t2, 1)));
                break;
              }
              default:
                return lt(t2, Tt("invalid option '%%%c' to 'format'"), a2[l2 - 1]);
            }
          }
          return _t(s2), 1;
        }, gmatch: function(t2) {
          let e2 = at(t2, 1), n2 = at(t2, 2), r2 = e2.length, a2 = n2.length;
          D(t2, 2);
          let u2 = new class {
            constructor() {
              this.src = NaN, this.p = NaN, this.lastmatch = NaN, this.ms = new qt();
            }
          }();
          return m(t2, u2), ce(u2.ms, t2, e2, r2, n2, a2), u2.src = 0, u2.p = 0, u2.lastmatch = null, E(t2, pe, 3), 1;
        }, gsub: function(t2) {
          let e2 = at(t2, 1), n2 = e2.length, r2 = at(t2, 2), a2 = r2.length, u2 = null, l2 = j(t2, 3), s2 = ot(t2, 4, n2 + 1), o2 = 94 === r2[0], i2 = 0, c2 = new qt(t2), _2 = new X();
          for (W(t2, l2 === L || l2 === h || l2 === f || l2 === d, 3, "string/function/table expected"), $(t2, _2), o2 && (r2 = r2.subarray(1), a2--), ce(c2, t2, e2, n2, r2, a2), e2 = 0, r2 = 0; i2 < s2; ) {
            let t3;
            if (_e(c2), null !== (t3 = se(c2, e2, r2)) && t3 !== u2) i2++, Le(c2, _2, e2, t3, l2), e2 = u2 = t3;
            else {
              if (!(e2 < c2.src_end)) break;
              z(_2, c2.src[e2++]);
            }
            if (o2) break;
          }
          return Y(_2, c2.src.subarray(e2, c2.src_end), c2.src_end - e2), _t(_2), U(t2, i2), 2;
        }, len: function(t2) {
          return U(t2, at(t2, 1).length), 1;
        }, lower: function(t2) {
          let e2 = at(t2, 1), n2 = e2.length, r2 = new Uint8Array(n2);
          for (let t3 = 0; t3 < n2; t3++) {
            let n3 = e2[t3];
            It(n3) && (n3 |= 32), r2[t3] = n3;
          }
          return I(t2, r2), 1;
        }, match: function(t2) {
          return fe(t2, 0);
        }, pack: function(t2) {
          let e2 = new X(), n2 = new Gt(t2), r2 = { s: at(t2, 1), off: 0 }, a2 = 1, u2 = 0;
          for (S(t2), $(t2, e2); r2.off < r2.s.length; ) {
            let l2 = Xt(n2, u2, r2), s2 = l2.opt, o2 = l2.size, i2 = l2.ntoalign;
            for (u2 += i2 + o2; i2-- > 0; ) z(e2, 0);
            switch (a2++, s2) {
              case 0: {
                let r3 = et(t2, a2);
                if (o2 < 4) {
                  let e3 = 1 << 8 * o2 - 1;
                  W(t2, -e3 <= r3 && r3 < e3, a2, "integer overflow");
                }
                zt(e2, r3, n2.islittle, o2, r3 < 0);
                break;
              }
              case 1: {
                let r3 = et(t2, a2);
                o2 < 4 && W(t2, r3 >>> 0 < 1 << 8 * o2, a2, "unsigned overflow"), zt(e2, r3 >>> 0, n2.islittle, o2, false);
                break;
              }
              case 2: {
                let r3 = ct(e2, o2), u3 = nt(t2, a2), l3 = new DataView(r3.buffer, r3.byteOffset, r3.byteLength);
                4 === o2 ? l3.setFloat32(0, u3, n2.islittle) : l3.setFloat64(0, u3, n2.islittle), J(e2, o2);
                break;
              }
              case 3: {
                let n3 = at(t2, a2), r3 = n3.length;
                for (W(t2, r3 <= o2, a2, "string longer than given size"), Y(e2, n3, r3); r3++ < o2; ) z(e2, 0);
                break;
              }
              case 4: {
                let r3 = at(t2, a2), l3 = r3.length;
                W(t2, o2 >= 4 || l3 < 1 << 8 * o2, a2, "string length does not fit in given size"), zt(e2, l3, n2.islittle, o2, 0), Y(e2, r3, l3), u2 += l3;
                break;
              }
              case 5: {
                let n3 = at(t2, a2), r3 = n3.length;
                W(t2, At(n3, 0) < 0, a2, "strings contains zeros"), Y(e2, n3, r3), z(e2, 0), u2 += r3 + 1;
                break;
              }
              case 6:
                z(e2, 0);
              case 7:
              case 8:
                a2--;
            }
          }
          return _t(e2), 1;
        }, packsize: function(t2) {
          let e2 = new Gt(t2), n2 = { s: at(t2, 1), off: 0 }, r2 = 0;
          for (; n2.off < n2.s.length; ) {
            let a2 = Xt(e2, r2, n2), u2 = a2.opt, l2 = a2.size, s2 = a2.ntoalign;
            switch (W(t2, r2 <= 2147483647 - (l2 += s2), 1, "format result too large"), r2 += l2, u2) {
              case 4:
              case 5:
                Q(t2, 1, "variable-length format");
            }
          }
          return U(t2, r2), 1;
        }, rep: function(t2) {
          let e2 = at(t2, 1), n2 = e2.length, r2 = et(t2, 2), a2 = it(t2, 3, ""), u2 = a2.length;
          if (r2 <= 0) N(t2, "");
          else {
            if (n2 + u2 < n2 || n2 + u2 > 2147483647 / r2) return lt(t2, Tt("resulting string too large"));
            {
              let l2 = r2 * n2 + (r2 - 1) * u2, s2 = new X(), o2 = tt(t2, s2, l2), i2 = 0;
              for (; r2-- > 1; ) o2.set(e2, i2), i2 += n2, u2 > 0 && (o2.set(a2, i2), i2 += u2);
              o2.set(e2, i2), ft(s2, l2);
            }
          }
          return 1;
        }, reverse: function(t2) {
          let e2 = at(t2, 1), n2 = e2.length, r2 = new Uint8Array(n2);
          for (let t3 = 0; t3 < n2; t3++) r2[t3] = e2[n2 - 1 - t3];
          return I(t2, r2), 1;
        }, sub: function(t2) {
          let e2 = at(t2, 1), n2 = e2.length, r2 = Ot(et(t2, 2), n2), a2 = Ot(ot(t2, 3, -1), n2);
          return r2 < 1 && (r2 = 1), a2 > n2 && (a2 = n2), r2 <= a2 ? I(t2, e2.subarray(r2 - 1, r2 - 1 + (a2 - r2 + 1))) : N(t2, ""), 1;
        }, unpack: function(t2) {
          let e2 = new Gt(t2), n2 = { s: at(t2, 1), off: 0 }, r2 = at(t2, 2), a2 = r2.length, u2 = Ot(ot(t2, 3, 1), a2) - 1, l2 = 0;
          for (W(t2, u2 <= a2 && u2 >= 0, 3, "initial position out of string"); n2.off < n2.s.length; ) {
            let s2 = Xt(e2, u2, n2), o2 = s2.opt, i2 = s2.size, c2 = s2.ntoalign;
            switch (u2 + c2 + i2 > a2 && Q(t2, 2, Tt("data string too short")), u2 += c2, rt(t2, 2, "too many results"), l2++, o2) {
              case 0:
              case 1: {
                let n3 = Yt(t2, r2.subarray(u2), e2.islittle, i2, 0 === o2);
                U(t2, n3);
                break;
              }
              case 2: {
                let n3 = Jt(0, r2.subarray(u2), e2.islittle, i2);
                w(t2, n3);
                break;
              }
              case 3:
                I(t2, r2.subarray(u2, u2 + i2));
                break;
              case 4: {
                let n3 = Yt(t2, r2.subarray(u2), e2.islittle, i2, 0);
                W(t2, u2 + n3 + i2 <= a2, 2, "data string too short"), I(t2, r2.subarray(u2 + i2, u2 + i2 + n3)), u2 += n3;
                break;
              }
              case 5: {
                let e3 = At(r2, 0, u2);
                -1 === e3 && (e3 = r2.length - u2), I(t2, r2.subarray(u2, e3)), u2 = e3 + 1;
                break;
              }
              case 7:
              case 6:
              case 8:
                l2--;
            }
            u2 += i2;
          }
          return U(t2, u2 + 1), l2 + 1;
        }, upper: function(t2) {
          let e2 = at(t2, 1), n2 = e2.length, r2 = new Uint8Array(n2);
          for (let t3 = 0; t3 < n2; t3++) {
            let n3 = e2[t3];
            wt(n3) && (n3 &= 223), r2[t3] = n3;
          }
          return I(t2, r2), 1;
        } };
        t.exports.luaopen_string = function(t2) {
          return st(t2, he), (function(t3) {
            g(t3, 0, 1), N(t3, ""), y(t3, -2), C(t3, -2), v(t3, 1), y(t3, -2), P(t3, -2, Tt("__index", true)), v(t3, 1);
          })(t2), 1;
        };
      }, function(t, e, n) {
        "use strict";
        const { lua_gettop: r, lua_pushcfunction: a, lua_pushfstring: u, lua_pushinteger: l, lua_pushnil: s, lua_pushstring: o, lua_pushvalue: i, lua_setfield: c, lua_tointeger: _ } = n(2), { luaL_Buffer: f, luaL_addvalue: p, luaL_argcheck: L, luaL_buffinit: h, luaL_checkinteger: d, luaL_checkstack: A, luaL_checkstring: g, luaL_error: T, luaL_newlib: x, luaL_optinteger: b, luaL_pushresult: O } = n(7), { luastring_of: k, to_luastring: v } = n(5), E = function(t2) {
          return 128 === (192 & t2);
        }, U = function(t2, e2) {
          return t2 >= 0 ? t2 : 0 - t2 > e2 ? 0 : e2 + t2 + 1;
        }, m = [255, 127, 2047, 65535], N = function(t2, e2) {
          let n2 = t2[e2], r2 = 0;
          if (n2 < 128) r2 = n2;
          else {
            let a2 = 0;
            for (; 64 & n2; ) {
              let u2 = t2[e2 + ++a2];
              if (128 != (192 & u2)) return null;
              r2 = r2 << 6 | 63 & u2, n2 <<= 1;
            }
            if (r2 |= (127 & n2) << 5 * a2, a2 > 3 || r2 > 1114111 || r2 <= m[a2]) return null;
            e2 += a2;
          }
          return { code: r2, pos: e2 + 1 };
        }, R = v("%U"), S = function(t2, e2) {
          let n2 = d(t2, e2);
          L(t2, 0 <= n2 && n2 <= 1114111, e2, "value out of range"), u(t2, R, n2);
        }, w = function(t2) {
          let e2 = g(t2, 1), n2 = e2.length, r2 = _(t2, 2) - 1;
          if (r2 < 0) r2 = 0;
          else if (r2 < n2) for (r2++; E(e2[r2]); ) r2++;
          if (r2 >= n2) return 0;
          {
            let n3 = N(e2, r2);
            return null === n3 || E(e2[n3.pos]) ? T(t2, v("invalid UTF-8 code")) : (l(t2, r2 + 1), l(t2, n3.code), 2);
          }
        }, I = { char: function(t2) {
          let e2 = r(t2);
          if (1 === e2) S(t2, 1);
          else {
            let n2 = new f();
            h(t2, n2);
            for (let r2 = 1; r2 <= e2; r2++) S(t2, r2), p(n2);
            O(n2);
          }
          return 1;
        }, codepoint: function(t2) {
          let e2 = g(t2, 1), n2 = U(b(t2, 2, 1), e2.length), r2 = U(b(t2, 3, n2), e2.length);
          if (L(t2, n2 >= 1, 2, "out of range"), L(t2, r2 <= e2.length, 3, "out of range"), n2 > r2) return 0;
          if (r2 - n2 >= Number.MAX_SAFE_INTEGER) return T(t2, "string slice too long");
          let a2 = r2 - n2 + 1;
          for (A(t2, a2, "string slice too long"), a2 = 0, n2 -= 1; n2 < r2; ) {
            let r3 = N(e2, n2);
            if (null === r3) return T(t2, "invalid UTF-8 code");
            l(t2, r3.code), n2 = r3.pos, a2++;
          }
          return a2;
        }, codes: function(t2) {
          return g(t2, 1), a(t2, w), i(t2, 1), l(t2, 0), 3;
        }, len: function(t2) {
          let e2 = 0, n2 = g(t2, 1), r2 = n2.length, a2 = U(b(t2, 2, 1), r2), u2 = U(b(t2, 3, -1), r2);
          for (L(t2, 1 <= a2 && --a2 <= r2, 2, "initial position out of string"), L(t2, --u2 < r2, 3, "final position out of string"); a2 <= u2; ) {
            let r3 = N(n2, a2);
            if (null === r3) return s(t2), l(t2, a2 + 1), 2;
            a2 = r3.pos, e2++;
          }
          return l(t2, e2), 1;
        }, offset: function(t2) {
          let e2 = g(t2, 1), n2 = d(t2, 2), r2 = n2 >= 0 ? 1 : e2.length + 1;
          if (r2 = U(b(t2, 3, r2), e2.length), L(t2, 1 <= r2 && --r2 <= e2.length, 3, "position out of range"), 0 === n2) for (; r2 > 0 && E(e2[r2]); ) r2--;
          else if (E(e2[r2]) && T(t2, "initial position is a continuation byte"), n2 < 0) for (; n2 < 0 && r2 > 0; ) {
            do {
              r2--;
            } while (r2 > 0 && E(e2[r2]));
            n2++;
          }
          else for (n2--; n2 > 0 && r2 < e2.length; ) {
            do {
              r2++;
            } while (E(e2[r2]));
            n2--;
          }
          return 0 === n2 ? l(t2, r2 + 1) : s(t2), 1;
        } }, y = k(91, 0, 45, 127, 194, 45, 244, 93, 91, 128, 45, 191, 93, 42);
        t.exports.luaopen_utf8 = function(t2) {
          return x(t2, I), o(t2, y), c(t2, -2, v("charpattern", true)), 1;
        };
      }, function(t, e, n) {
        "use strict";
        const { LUA_OPLT: r, LUA_TNUMBER: a, lua_compare: u, lua_gettop: l, lua_isinteger: s, lua_isnoneornil: o, lua_pushboolean: i, lua_pushinteger: c, lua_pushliteral: _, lua_pushnil: f, lua_pushnumber: p, lua_pushvalue: L, lua_setfield: h, lua_settop: d, lua_tointeger: A, lua_tointegerx: g, lua_type: T } = n(2), { luaL_argcheck: x, luaL_argerror: b, luaL_checkany: O, luaL_checkinteger: k, luaL_checknumber: v, luaL_error: E, luaL_newlib: U, luaL_optnumber: m } = n(7), { LUA_MAXINTEGER: N, LUA_MININTEGER: R, lua_numbertointeger: S } = n(3), { to_luastring: w } = n(5);
        let I;
        const y = function() {
          return I = 1103515245 * I + 12345 & 2147483647;
        }, M = function(t2, e2) {
          let n2 = S(e2);
          false !== n2 ? c(t2, n2) : p(t2, e2);
        }, P = { abs: function(t2) {
          if (s(t2, 1)) {
            let e2 = A(t2, 1);
            e2 < 0 && (e2 = 0 | -e2), c(t2, e2);
          } else p(t2, Math.abs(v(t2, 1)));
          return 1;
        }, acos: function(t2) {
          return p(t2, Math.acos(v(t2, 1))), 1;
        }, asin: function(t2) {
          return p(t2, Math.asin(v(t2, 1))), 1;
        }, atan: function(t2) {
          let e2 = v(t2, 1), n2 = m(t2, 2, 1);
          return p(t2, Math.atan2(e2, n2)), 1;
        }, ceil: function(t2) {
          return s(t2, 1) ? d(t2, 1) : M(t2, Math.ceil(v(t2, 1))), 1;
        }, cos: function(t2) {
          return p(t2, Math.cos(v(t2, 1))), 1;
        }, deg: function(t2) {
          return p(t2, v(t2, 1) * (180 / Math.PI)), 1;
        }, exp: function(t2) {
          return p(t2, Math.exp(v(t2, 1))), 1;
        }, floor: function(t2) {
          return s(t2, 1) ? d(t2, 1) : M(t2, Math.floor(v(t2, 1))), 1;
        }, fmod: function(t2) {
          if (s(t2, 1) && s(t2, 2)) {
            let e2 = A(t2, 2);
            0 === e2 ? b(t2, 2, "zero") : c(t2, A(t2, 1) % e2 | 0);
          } else {
            let e2 = v(t2, 1), n2 = v(t2, 2);
            p(t2, e2 % n2);
          }
          return 1;
        }, log: function(t2) {
          let e2, n2 = v(t2, 1);
          if (o(t2, 2)) e2 = Math.log(n2);
          else {
            let r2 = v(t2, 2);
            e2 = 2 === r2 ? Math.log2(n2) : 10 === r2 ? Math.log10(n2) : Math.log(n2) / Math.log(r2);
          }
          return p(t2, e2), 1;
        }, max: function(t2) {
          let e2 = l(t2), n2 = 1;
          x(t2, e2 >= 1, 1, "value expected");
          for (let a2 = 2; a2 <= e2; a2++) u(t2, n2, a2, r) && (n2 = a2);
          return L(t2, n2), 1;
        }, min: function(t2) {
          let e2 = l(t2), n2 = 1;
          x(t2, e2 >= 1, 1, "value expected");
          for (let a2 = 2; a2 <= e2; a2++) u(t2, a2, n2, r) && (n2 = a2);
          return L(t2, n2), 1;
        }, modf: function(t2) {
          if (s(t2, 1)) d(t2, 1), p(t2, 0);
          else {
            let e2 = v(t2, 1), n2 = e2 < 0 ? Math.ceil(e2) : Math.floor(e2);
            M(t2, n2), p(t2, e2 === n2 ? 0 : e2 - n2);
          }
          return 2;
        }, rad: function(t2) {
          return p(t2, v(t2, 1) * (Math.PI / 180)), 1;
        }, random: function(t2) {
          let e2, n2, r2 = void 0 === I ? Math.random() : y() / 2147483648;
          switch (l(t2)) {
            case 0:
              return p(t2, r2), 1;
            case 1:
              e2 = 1, n2 = k(t2, 1);
              break;
            case 2:
              e2 = k(t2, 1), n2 = k(t2, 2);
              break;
            default:
              return E(t2, "wrong number of arguments");
          }
          return x(t2, e2 <= n2, 1, "interval is empty"), x(t2, e2 >= 0 || n2 <= N + e2, 1, "interval too large"), r2 *= n2 - e2 + 1, c(t2, Math.floor(r2) + e2), 1;
        }, randomseed: function(t2) {
          return (function(t3) {
            0 == (I = 0 | t3) && (I = 1);
          })(v(t2, 1)), y(), 0;
        }, sin: function(t2) {
          return p(t2, Math.sin(v(t2, 1))), 1;
        }, sqrt: function(t2) {
          return p(t2, Math.sqrt(v(t2, 1))), 1;
        }, tan: function(t2) {
          return p(t2, Math.tan(v(t2, 1))), 1;
        }, tointeger: function(t2) {
          let e2 = g(t2, 1);
          return false !== e2 ? c(t2, e2) : (O(t2, 1), f(t2)), 1;
        }, type: function(t2) {
          return T(t2, 1) === a ? s(t2, 1) ? _(t2, "integer") : _(t2, "float") : (O(t2, 1), f(t2)), 1;
        }, ult: function(t2) {
          let e2 = k(t2, 1), n2 = k(t2, 2);
          return i(t2, e2 >= 0 ? n2 < 0 || e2 < n2 : n2 < 0 && e2 < n2), 1;
        } };
        t.exports.luaopen_math = function(t2) {
          return U(t2, P), p(t2, Math.PI), h(t2, -2, w("pi", true)), p(t2, 1 / 0), h(t2, -2, w("huge", true)), c(t2, N), h(t2, -2, w("maxinteger", true)), c(t2, R), h(t2, -2, w("mininteger", true)), 1;
        };
      }, function(t, e, n) {
        "use strict";
        const { LUA_MASKCALL: r, LUA_MASKCOUNT: a, LUA_MASKLINE: u, LUA_MASKRET: l, LUA_REGISTRYINDEX: s, LUA_TFUNCTION: o, LUA_TNIL: i, LUA_TTABLE: c, LUA_TUSERDATA: _, lua_Debug: f, lua_call: p, lua_checkstack: L, lua_gethook: h, lua_gethookcount: d, lua_gethookmask: A, lua_getinfo: g, lua_getlocal: T, lua_getmetatable: x, lua_getstack: b, lua_getupvalue: O, lua_getuservalue: k, lua_insert: v, lua_iscfunction: E, lua_isfunction: U, lua_isnoneornil: m, lua_isthread: N, lua_newtable: R, lua_pcall: S, lua_pop: w, lua_pushboolean: I, lua_pushfstring: y, lua_pushinteger: M, lua_pushlightuserdata: P, lua_pushliteral: C, lua_pushnil: D, lua_pushstring: V, lua_pushvalue: B, lua_rawgetp: G, lua_rawsetp: K, lua_rotate: F, lua_setfield: j, lua_sethook: H, lua_setlocal: X, lua_setmetatable: z, lua_settop: Y, lua_setupvalue: J, lua_setuservalue: Z, lua_tojsstring: q, lua_toproxy: W, lua_tostring: Q, lua_tothread: $, lua_touserdata: tt, lua_type: et, lua_upvalueid: nt, lua_upvaluejoin: rt, lua_xmove: at } = n(2), { luaL_argcheck: ut, luaL_argerror: lt, luaL_checkany: st, luaL_checkinteger: ot, luaL_checkstring: it, luaL_checktype: ct, luaL_error: _t, luaL_loadbuffer: ft, luaL_newlib: pt, luaL_optinteger: Lt, luaL_optstring: ht, luaL_traceback: dt, lua_writestringerror: At } = n(7), gt = n(17), { luastring_indexOf: Tt, to_luastring: xt } = n(5), bt = function(t2, e2, n2) {
          t2 === e2 || L(e2, n2) || _t(t2, xt("stack overflow", true));
        }, Ot = function(t2) {
          return N(t2, 1) ? { arg: 1, thread: $(t2, 1) } : { arg: 0, thread: t2 };
        }, kt = function(t2, e2, n2) {
          V(t2, n2), j(t2, -2, e2);
        }, vt = function(t2, e2, n2) {
          M(t2, n2), j(t2, -2, e2);
        }, Et = function(t2, e2, n2) {
          I(t2, n2), j(t2, -2, e2);
        }, Ut = function(t2, e2, n2) {
          t2 == e2 ? F(t2, -2, 1) : at(e2, t2, 1), j(t2, -2, n2);
        }, mt = function(t2, e2) {
          let n2 = ot(t2, 2);
          ct(t2, 1, o);
          let r2 = e2 ? O(t2, 1, n2) : J(t2, 1, n2);
          return null === r2 ? 0 : (V(t2, r2), v(t2, -(e2 + 1)), e2 + 1);
        }, Nt = function(t2, e2, n2) {
          let r2 = ot(t2, n2);
          return ct(t2, e2, o), ut(t2, null !== O(t2, e2, r2), n2, "invalid upvalue index"), r2;
        }, Rt = xt("__hooks__", true), St = ["call", "return", "line", "count", "tail call"].map((t2) => xt(t2)), wt = function(t2, e2) {
          G(t2, s, Rt);
          let n2 = tt(t2, -1).get(t2);
          n2 && (n2(t2), V(t2, St[e2.event]), e2.currentline >= 0 ? M(t2, e2.currentline) : D(t2), gt.lua_assert(g(t2, xt("lS"), e2)), p(t2, 2, 0));
        }, It = { gethook: function(t2) {
          let e2 = Ot(t2).thread, n2 = new Uint8Array(5), a2 = A(e2), o2 = h(e2);
          null === o2 ? D(t2) : o2 !== wt ? C(t2, "external hook") : (G(t2, s, Rt), tt(t2, -1).get(e2)(t2));
          return V(t2, (function(t3, e3) {
            let n3 = 0;
            return t3 & r && (e3[n3++] = 99), t3 & l && (e3[n3++] = 114), t3 & u && (e3[n3++] = 108), e3.subarray(0, n3);
          })(a2, n2)), M(t2, d(e2)), 3;
        }, getinfo: function(t2) {
          let e2 = new f(), n2 = Ot(t2), r2 = n2.arg, a2 = n2.thread, u2 = ht(t2, r2 + 2, "flnStu");
          if (bt(t2, a2, 3), U(t2, r2 + 1)) u2 = y(t2, xt(">%s"), u2), B(t2, r2 + 1), at(t2, a2, 1);
          else if (!b(a2, ot(t2, r2 + 1), e2)) return D(t2), 1;
          return g(a2, u2, e2) || lt(t2, r2 + 2, "invalid option"), R(t2), Tt(u2, 83) > -1 && (kt(t2, xt("source", true), e2.source), kt(t2, xt("short_src", true), e2.short_src), vt(t2, xt("linedefined", true), e2.linedefined), vt(t2, xt("lastlinedefined", true), e2.lastlinedefined), kt(t2, xt("what", true), e2.what)), Tt(u2, 108) > -1 && vt(t2, xt("currentline", true), e2.currentline), Tt(u2, 117) > -1 && (vt(t2, xt("nups", true), e2.nups), vt(t2, xt("nparams", true), e2.nparams), Et(t2, xt("isvararg", true), e2.isvararg)), Tt(u2, 110) > -1 && (kt(t2, xt("name", true), e2.name), kt(t2, xt("namewhat", true), e2.namewhat)), Tt(u2, 116) > -1 && Et(t2, xt("istailcall", true), e2.istailcall), Tt(u2, 76) > -1 && Ut(t2, a2, xt("activelines", true)), Tt(u2, 102) > -1 && Ut(t2, a2, xt("func", true)), 1;
        }, getlocal: function(t2) {
          let e2 = Ot(t2), n2 = e2.thread, r2 = e2.arg, a2 = new f(), u2 = ot(t2, r2 + 2);
          if (U(t2, r2 + 1)) return B(t2, r2 + 1), V(t2, T(t2, null, u2)), 1;
          {
            let e3 = ot(t2, r2 + 1);
            if (!b(n2, e3, a2)) return lt(t2, r2 + 1, "level out of range");
            bt(t2, n2, 1);
            let l2 = T(n2, a2, u2);
            return l2 ? (at(n2, t2, 1), V(t2, l2), F(t2, -2, 1), 2) : (D(t2), 1);
          }
        }, getmetatable: function(t2) {
          return st(t2, 1), x(t2, 1) || D(t2), 1;
        }, getregistry: function(t2) {
          return B(t2, s), 1;
        }, getupvalue: function(t2) {
          return mt(t2, 1);
        }, getuservalue: function(t2) {
          return et(t2, 1) !== _ ? D(t2) : k(t2, 1), 1;
        }, sethook: function(t2) {
          let e2, n2, c2, _2, f2 = Ot(t2), p2 = f2.thread, L2 = f2.arg;
          if (m(t2, L2 + 1)) Y(t2, L2 + 1), c2 = null, e2 = 0, n2 = 0;
          else {
            const s2 = it(t2, L2 + 2);
            ct(t2, L2 + 1, o), n2 = Lt(t2, L2 + 3, 0), c2 = wt, e2 = (function(t3, e3) {
              let n3 = 0;
              return Tt(t3, 99) > -1 && (n3 |= r), Tt(t3, 114) > -1 && (n3 |= l), Tt(t3, 108) > -1 && (n3 |= u), e3 > 0 && (n3 |= a), n3;
            })(s2, n2);
          }
          G(t2, s, Rt) === i ? (_2 = /* @__PURE__ */ new WeakMap(), P(t2, _2), K(t2, s, Rt)) : _2 = tt(t2, -1);
          let h2 = W(t2, L2 + 1);
          return _2.set(p2, h2), H(p2, c2, e2, n2), 0;
        }, setlocal: function(t2) {
          let e2 = Ot(t2), n2 = e2.thread, r2 = e2.arg, a2 = new f(), u2 = ot(t2, r2 + 1), l2 = ot(t2, r2 + 2);
          if (!b(n2, u2, a2)) return lt(t2, r2 + 1, "level out of range");
          st(t2, r2 + 3), Y(t2, r2 + 3), bt(t2, n2, 1), at(t2, n2, 1);
          let s2 = X(n2, a2, l2);
          return null === s2 && w(n2, 1), V(t2, s2), 1;
        }, setmetatable: function(t2) {
          const e2 = et(t2, 2);
          return ut(t2, e2 == i || e2 == c, 2, "nil or table expected"), Y(t2, 2), z(t2, 1), 1;
        }, setupvalue: function(t2) {
          return st(t2, 3), mt(t2, 0);
        }, setuservalue: function(t2) {
          return ct(t2, 1, _), st(t2, 2), Y(t2, 2), Z(t2, 1), 1;
        }, traceback: function(t2) {
          let e2 = Ot(t2), n2 = e2.thread, r2 = e2.arg, a2 = Q(t2, r2 + 1);
          if (null !== a2 || m(t2, r2 + 1)) {
            let e3 = Lt(t2, r2 + 2, t2 === n2 ? 1 : 0);
            dt(t2, n2, a2, e3);
          } else B(t2, r2 + 1);
          return 1;
        }, upvalueid: function(t2) {
          let e2 = Nt(t2, 1, 2);
          return P(t2, nt(t2, 1, e2)), 1;
        }, upvaluejoin: function(t2) {
          let e2 = Nt(t2, 1, 2), n2 = Nt(t2, 3, 4);
          return ut(t2, !E(t2, 1), 1, "Lua function expected"), ut(t2, !E(t2, 3), 3, "Lua function expected"), rt(t2, 1, e2, 3, n2), 0;
        } };
        let yt;
        "undefined" != typeof window && (yt = function() {
          let t2 = prompt("lua_debug>", "");
          return null !== t2 ? t2 : "";
        }), yt && (It.debug = function(t2) {
          for (; ; ) {
            let e2 = yt();
            if ("cont" === e2) return 0;
            if (0 === e2.length) continue;
            let n2 = xt(e2);
            (ft(t2, n2, n2.length, xt("=(debug command)", true)) || S(t2, 0, 0, 0)) && At(q(t2, -1), "\n"), Y(t2, 0);
          }
        });
        t.exports.luaopen_debug = function(t2) {
          return pt(t2, It), 1;
        };
      }, function(t, e, n) {
        "use strict";
        const { LUA_DIRSEP: r, LUA_EXEC_DIR: a, LUA_JSPATH_DEFAULT: u, LUA_PATH_DEFAULT: l, LUA_PATH_MARK: s, LUA_PATH_SEP: o } = n(3), { LUA_OK: i, LUA_REGISTRYINDEX: c, LUA_TNIL: _, LUA_TTABLE: f, lua_callk: p, lua_createtable: L, lua_getfield: h, lua_insert: d, lua_isfunction: A, lua_isnil: g, lua_isstring: T, lua_newtable: x, lua_pop: b, lua_pushboolean: O, lua_pushcclosure: k, lua_pushcfunction: v, lua_pushfstring: E, lua_pushglobaltable: U, lua_pushlightuserdata: m, lua_pushliteral: N, lua_pushlstring: R, lua_pushnil: S, lua_pushstring: w, lua_pushvalue: I, lua_rawgeti: y, lua_rawgetp: M, lua_rawseti: P, lua_rawsetp: C, lua_remove: D, lua_setfield: V, lua_setmetatable: B, lua_settop: G, lua_toboolean: K, lua_tostring: F, lua_touserdata: j, lua_upvalueindex: H } = n(2), { LUA_LOADED_TABLE: X, LUA_PRELOAD_TABLE: z, luaL_Buffer: Y, luaL_addvalue: J, luaL_buffinit: Z, luaL_checkstring: q, luaL_error: W, luaL_getsubtable: Q, luaL_gsub: $, luaL_len: tt, luaL_loadfile: et, luaL_newlib: nt, luaL_optstring: rt, luaL_pushresult: at, luaL_setfuncs: ut } = n(7), lt = n(17), { luastring_indexOf: st, to_jsstring: ot, to_luastring: it, to_uristring: ct } = n(5), _t = n(0), ft = "undefined" != typeof window ? window : "undefined" != typeof WorkerGlobalScope && self instanceof WorkerGlobalScope ? self : (0, eval)("this"), pt = it("__JSLIBS__"), Lt = r, ht = r, dt = it("luaopen_"), At = it("_"), gt = it("");
        let Tt;
        Tt = function(t2, e2, n2) {
          e2 = ct(e2);
          let r2 = new XMLHttpRequest();
          if (r2.open("GET", e2, false), r2.send(), r2.status < 200 || r2.status >= 300) return w(t2, it(`${r2.status}: ${r2.statusText}`)), null;
          let a2, u2 = r2.response;
          /\/\/[#@] sourceURL=/.test(u2) || (u2 += " //# sourceURL=" + e2);
          try {
            a2 = Function("fengari", u2);
          } catch (e3) {
            return w(t2, it(`${e3.name}: ${e3.message}`)), null;
          }
          let l2 = a2(_t);
          return "function" == typeof l2 || "object" == typeof l2 && null !== l2 ? l2 : void 0 === l2 ? ft : (w(t2, it(`library returned unexpected type (${typeof l2})`)), null);
        };
        let xt;
        xt = function(t2) {
          t2 = ct(t2);
          let e2 = new XMLHttpRequest();
          return e2.open("GET", t2, false), e2.send(), e2.status >= 200 && e2.status <= 299;
        };
        const bt = function(t2, e2, n2) {
          let r2 = vt(t2, e2);
          if (null === r2) {
            if (null === (r2 = Tt(t2, e2, n2[0] === "*".charCodeAt(0)))) return 1;
            Et(t2, e2, r2);
          }
          if (n2[0] === "*".charCodeAt(0)) return O(t2, 1), 0;
          {
            let e3 = (function(t3, e4, n3) {
              let r3 = e4[ot(n3)];
              return r3 && "function" == typeof r3 ? r3 : (E(t3, it("undefined symbol: %s"), n3), null);
            })(t2, r2, n2);
            return null === e3 ? 2 : (v(t2, e3), 0);
          }
        }, Ot = ft, kt = function(t2, e2, n2, r2) {
          let a2 = `${n2}${lt.LUA_VERSUFFIX}`;
          w(t2, it(a2));
          let u2 = Ot[a2];
          void 0 === u2 && (u2 = Ot[n2]), void 0 === u2 || (function(t3) {
            h(t3, c, it("LUA_NOENV"));
            let e3 = K(t3, -1);
            return b(t3, 1), e3;
          })(t2) ? w(t2, r2) : (u2 = $(t2, it(u2), it(o + o, true), it(o + ot(gt) + o, true)), $(t2, u2, gt, r2), D(t2, -2)), V(t2, -3, e2), b(t2, 1);
        }, vt = function(t2, e2) {
          M(t2, c, pt), h(t2, -1, e2);
          let n2 = j(t2, -1);
          return b(t2, 2), n2;
        }, Et = function(t2, e2, n2) {
          M(t2, c, pt), m(t2, n2), I(t2, -1), V(t2, -3, e2), P(t2, -2, tt(t2, -2) + 1), b(t2, 1);
        }, Ut = function(t2, e2) {
          for (; e2[0] === o.charCodeAt(0); ) e2 = e2.subarray(1);
          if (0 === e2.length) return null;
          let n2 = st(e2, o.charCodeAt(0));
          return n2 < 0 && (n2 = e2.length), R(t2, e2, n2), e2.subarray(n2);
        }, mt = function(t2, e2, n2, r2, a2) {
          let u2 = new Y();
          for (Z(t2, u2), 0 !== r2[0] && (e2 = $(t2, e2, r2, a2)); null !== (n2 = Ut(t2, n2)); ) {
            let n3 = $(t2, F(t2, -1), it(s, true), e2);
            if (D(t2, -2), xt(n3)) return n3;
            E(t2, it("\n	no file '%s'"), n3), D(t2, -2), J(u2);
          }
          return at(u2), null;
        }, Nt = function(t2, e2, n2, r2) {
          h(t2, H(1), n2);
          let a2 = F(t2, -1);
          return null === a2 && W(t2, it("'package.%s' must be a string"), n2), mt(t2, e2, a2, it("."), r2);
        }, Rt = function(t2, e2, n2) {
          return e2 ? (w(t2, n2), 2) : W(t2, it("error loading module '%s' from file '%s':\n	%s"), F(t2, 1), n2, F(t2, -1));
        }, St = function(t2) {
          let e2 = q(t2, 1), n2 = Nt(t2, e2, it("path", true), it(ht, true));
          return null === n2 ? 1 : Rt(t2, et(t2, n2) === i, n2);
        }, wt = function(t2, e2, n2) {
          let r2;
          n2 = $(t2, n2, it("."), At);
          let a2 = st(n2, "-".charCodeAt(0));
          if (a2 >= 0) {
            r2 = R(t2, n2, a2), r2 = E(t2, it("%s%s"), dt, r2);
            let u2 = bt(t2, e2, r2);
            if (2 !== u2) return u2;
            n2 = a2 + 1;
          }
          return r2 = E(t2, it("%s%s"), dt, n2), bt(t2, e2, r2);
        }, It = function(t2) {
          let e2 = q(t2, 1), n2 = Nt(t2, e2, it("jspath", true), it(Lt, true));
          return null === n2 ? 1 : Rt(t2, 0 === wt(t2, n2, e2), n2);
        }, yt = function(t2) {
          let e2, n2 = q(t2, 1), r2 = st(n2, ".".charCodeAt(0));
          if (r2 < 0) return 0;
          R(t2, n2, r2);
          let a2 = Nt(t2, F(t2, -1), it("jspath", true), it(Lt, true));
          return null === a2 ? 1 : 0 !== (e2 = wt(t2, a2, n2)) ? 2 != e2 ? Rt(t2, 0, a2) : (w(t2, it("\n	no module '%s' in file '%s'"), n2, a2), 1) : (w(t2, a2), 2);
        }, Mt = function(t2) {
          let e2 = q(t2, 1);
          return h(t2, c, z), h(t2, -1, e2) === _ && E(t2, it("\n	no field package.preload['%s']"), e2), 1;
        }, Pt = function(t2, e2, n2) {
          for (; e2 === i ? (y(t2, 3, n2.i) === _ && (b(t2, 1), at(n2.msg), W(t2, it("module '%s' not found:%s"), n2.name, F(t2, -1))), w(t2, n2.name), p(t2, 1, 2, n2, Pt)) : e2 = i, !A(t2, -2); n2.i++) T(t2, -2) ? (b(t2, 1), J(n2.msg)) : b(t2, 2);
          return n2.k(t2, i, n2.ctx);
        }, Ct = function(t2, e2, n2) {
          return w(t2, n2), d(t2, -2), p(t2, 2, 1, n2, Dt), Dt(t2, i, n2);
        }, Dt = function(t2, e2, n2) {
          let r2 = n2;
          return g(t2, -1) || V(t2, 2, r2), h(t2, 2, r2) == _ && (O(t2, 1), I(t2, -1), V(t2, 2, r2)), 1;
        }, Vt = { loadlib: function(t2) {
          let e2 = q(t2, 1), n2 = q(t2, 2), r2 = bt(t2, e2, n2);
          return 0 === r2 ? 1 : (S(t2), d(t2, -2), N(t2, 1 === r2 ? "open" : "init"), 3);
        }, searchpath: function(t2) {
          return null !== mt(t2, q(t2, 1), q(t2, 2), rt(t2, 3, "."), rt(t2, 4, r)) ? 1 : (S(t2), d(t2, -2), 2);
        } }, Bt = { require: function(t2) {
          let e2 = q(t2, 1);
          return G(t2, 1), h(t2, c, X), h(t2, 2, e2), K(t2, -1) ? 1 : (b(t2, 1), (function(t3, e3, n2, r2) {
            let a2 = new Y();
            return Z(t3, a2), h(t3, H(1), it("searchers", true)) !== f && W(t3, it("'package.searchers' must be a table")), Pt(t3, i, { name: e3, i: 1, msg: a2, ctx: n2, k: r2 });
          })(t2, e2, e2, Ct));
        } };
        t.exports.luaopen_package = function(t2) {
          return (function(t3) {
            x(t3), L(t3, 0, 1), B(t3, -2), C(t3, c, pt);
          })(t2), nt(t2, Vt), (function(t3) {
            let e2 = [Mt, St, It, yt, null];
            L(t3);
            for (let n2 = 0; e2[n2]; n2++) I(t3, -2), k(t3, e2[n2], 1), P(t3, -2, n2 + 1);
            V(t3, -2, it("searchers", true));
          })(t2), kt(t2, it("path", true), "LUA_PATH", l), kt(t2, it("jspath", true), "LUA_JSPATH", u), N(t2, r + "\n" + o + "\n" + s + "\n" + a + "\n-\n"), V(t2, -2, it("config", true)), Q(t2, c, X), V(t2, -2, it("loaded", true)), Q(t2, c, z), V(t2, -2, it("preload", true)), U(t2), I(t2, -2), ut(t2, Bt, 1), b(t2, 1), 1;
        };
      }, function(t, e, n) {
        const { lua_pushinteger: r, lua_pushliteral: a, lua_setfield: u } = n(2), { luaL_newlib: l } = n(7), { FENGARI_AUTHORS: s, FENGARI_COPYRIGHT: o, FENGARI_RELEASE: i, FENGARI_VERSION: c, FENGARI_VERSION_MAJOR: _, FENGARI_VERSION_MINOR: f, FENGARI_VERSION_NUM: p, FENGARI_VERSION_RELEASE: L, to_luastring: h } = n(5);
        t.exports.luaopen_fengari = function(t2) {
          return l(t2, {}), a(t2, s), u(t2, -2, h("AUTHORS")), a(t2, o), u(t2, -2, h("COPYRIGHT")), a(t2, i), u(t2, -2, h("RELEASE")), a(t2, c), u(t2, -2, h("VERSION")), a(t2, _), u(t2, -2, h("VERSION_MAJOR")), a(t2, f), u(t2, -2, h("VERSION_MINOR")), r(t2, p), u(t2, -2, h("VERSION_NUM")), a(t2, L), u(t2, -2, h("VERSION_RELEASE")), 1;
        };
      }, function(t, e, n) {
        "use strict";
        n.r(e), n.d(e, "L", function() {
          return R;
        }), n.d(e, "load", function() {
          return S;
        });
        var r = n(0);
        n.d(e, "FENGARI_AUTHORS", function() {
          return r.FENGARI_AUTHORS;
        }), n.d(e, "FENGARI_COPYRIGHT", function() {
          return r.FENGARI_COPYRIGHT;
        }), n.d(e, "FENGARI_RELEASE", function() {
          return r.FENGARI_RELEASE;
        }), n.d(e, "FENGARI_VERSION", function() {
          return r.FENGARI_VERSION;
        }), n.d(e, "FENGARI_VERSION_MAJOR", function() {
          return r.FENGARI_VERSION_MAJOR;
        }), n.d(e, "FENGARI_VERSION_MINOR", function() {
          return r.FENGARI_VERSION_MINOR;
        }), n.d(e, "FENGARI_VERSION_NUM", function() {
          return r.FENGARI_VERSION_NUM;
        }), n.d(e, "FENGARI_VERSION_RELEASE", function() {
          return r.FENGARI_VERSION_RELEASE;
        }), n.d(e, "luastring_eq", function() {
          return r.luastring_eq;
        }), n.d(e, "luastring_indexOf", function() {
          return r.luastring_indexOf;
        }), n.d(e, "luastring_of", function() {
          return r.luastring_of;
        }), n.d(e, "to_jsstring", function() {
          return r.to_jsstring;
        }), n.d(e, "to_luastring", function() {
          return r.to_luastring;
        }), n.d(e, "to_uristring", function() {
          return r.to_uristring;
        }), n.d(e, "lua", function() {
          return r.lua;
        }), n.d(e, "lauxlib", function() {
          return r.lauxlib;
        }), n.d(e, "lualib", function() {
          return r.lualib;
        });
        var a = n(21);
        n.d(e, "interop", function() {
          return a;
        });
        const { LUA_ERRRUN: u, LUA_ERRSYNTAX: l, LUA_OK: s, LUA_VERSION_MAJOR: o, LUA_VERSION_MINOR: i, lua_Debug: c, lua_getinfo: _, lua_getstack: f, lua_gettop: p, lua_insert: L, lua_pcall: h, lua_pop: d, lua_pushcfunction: A, lua_pushstring: g, lua_remove: T, lua_setglobal: x, lua_tojsstring: b } = r.lua, { luaL_loadbuffer: O, luaL_newstate: k, luaL_requiref: v } = r.lauxlib, { checkjs: E, luaopen_js: U, push: m, tojs: N } = a, R = k();
        function S(t2, e2) {
          if ("string" == typeof t2) t2 = Object(r.to_luastring)(t2);
          else if (!(t2 instanceof Uint8Array)) throw new TypeError("expects an array of bytes or javascript string");
          e2 = e2 ? Object(r.to_luastring)(e2) : null;
          let n2, a2 = O(R, t2, null, e2);
          if (n2 = a2 === l ? new SyntaxError(b(R, -1)) : N(R, -1), d(R, 1), a2 !== s) throw n2;
          return n2;
        }
        if (r.lualib.luaL_openlibs(R), v(R, Object(r.to_luastring)("js"), U, 1), d(R, 1), g(R, Object(r.to_luastring)(r.FENGARI_COPYRIGHT)), x(R, Object(r.to_luastring)("_COPYRIGHT")), "undefined" != typeof document && document instanceof HTMLDocument) {
          const t2 = function(t3) {
            switch (t3) {
              case "anonymous":
                return "omit";
              case "use-credentials":
                return "include";
              default:
                return "same-origin";
            }
          }, e2 = function(t3) {
            let e3 = new c();
            return f(t3, 2, e3) && _(t3, Object(r.to_luastring)("Sl"), e3), m(t3, new ErrorEvent("error", { bubbles: true, cancelable: true, message: b(t3, 1), error: N(t3, 1), filename: e3.short_src ? Object(r.to_jsstring)(e3.short_src) : void 0, lineno: e3.currentline > 0 ? e3.currentline : void 0 })), 1;
          }, n2 = function(t3, n3, r2) {
            let a3, o2 = O(R, n3, null, r2);
            if (o2 === l) {
              let e3 = b(R, -1), n4 = t3.src ? t3.src : document.location, r3 = void 0, u2 = new SyntaxError(e3, n4, r3);
              a3 = new ErrorEvent("error", { message: e3, error: u2, filename: n4, lineno: r3 });
            } else if (o2 === s) {
              let n4 = p(R);
              A(R, e2), L(R, n4), Object.defineProperty(document, "currentScript", { value: t3, configurable: true }), o2 = h(R, 0, 0, n4), delete document.currentScript, T(R, n4), o2 === u && (a3 = E(R, -1));
            }
            o2 !== s && (void 0 === a3 && (a3 = new ErrorEvent("error", { message: b(R, -1), error: N(R, -1) })), d(R, 1), window.dispatchEvent(a3) && console.error("uncaught exception", a3.error));
          }, a2 = function(t3, e3, a3) {
            if (t3.status >= 200 && t3.status < 300) {
              let u2 = t3.response;
              u2 = "string" == typeof u2 ? Object(r.to_luastring)(t3.response) : new Uint8Array(u2), n2(e3, u2, a3);
            } else e3.dispatchEvent(new Event("error"));
          }, g2 = function(e3) {
            if (e3.src) {
              let u2 = Object(r.to_luastring)("@" + e3.src);
              if ("complete" === document.readyState || e3.async) if ("function" == typeof fetch) fetch(e3.src, { method: "GET", credentials: t2(e3.crossorigin), redirect: "follow", integrity: e3.integrity }).then(function(t3) {
                if (t3.ok) return t3.arrayBuffer();
                throw new Error("unable to fetch");
              }).then(function(t3) {
                let r2 = new Uint8Array(t3);
                n2(e3, r2, u2);
              }).catch(function(t3) {
                e3.dispatchEvent(new Event("error"));
              });
              else {
                let t3 = new XMLHttpRequest();
                t3.open("GET", e3.src, true), t3.responseType = "arraybuffer", t3.onreadystatechange = function() {
                  4 === t3.readyState && a2(t3, e3, u2);
                }, t3.send();
              }
              else {
                let t3 = new XMLHttpRequest();
                t3.open("GET", e3.src, false), t3.send(), a2(t3, e3, u2);
              }
            } else {
              let t3 = Object(r.to_luastring)(e3.innerHTML), a3 = e3.id ? Object(r.to_luastring)("=" + e3.id) : t3;
              n2(e3, t3, a3);
            }
          }, x2 = /^(.*?\/.*?)([\t ]*;.*)?$/, k2 = /^(\d+)\.(\d+)$/, v2 = function(t3) {
            if ("SCRIPT" !== t3.tagName) return;
            let e3 = x2.exec(t3.type);
            if (!e3) return;
            let n3 = e3[1];
            if ("application/lua" === n3 || "text/lua" === n3) {
              if (t3.hasAttribute("lua-version")) {
                let e4 = k2.exec(t3.getAttribute("lua-version"));
                if (!e4 || e4[1] !== o || e4[2] !== i) return;
              }
              g2(t3);
            }
          };
          "undefined" != typeof MutationObserver ? new MutationObserver(function(t3, e3) {
            for (let e4 = 0; e4 < t3.length; e4++) {
              let n3 = t3[e4];
              for (let t4 = 0; t4 < n3.addedNodes.length; t4++) v2(n3.addedNodes[t4]);
            }
          }).observe(document, { childList: true, subtree: true }) : console.warn && console.warn("fengari-web: MutationObserver not found; lua script tags will not be run when inserted");
          const U2 = 'script[type^="application/lua"], script[type^="text/lua"]';
          Array.prototype.forEach.call(document.querySelectorAll(U2), v2);
        }
      }, function(t, e, n) {
        "use strict";
        const { LUA_MULTRET: r, LUA_OPADD: a, LUA_OPBAND: u, LUA_OPBNOT: l, LUA_OPBOR: s, LUA_OPBXOR: o, LUA_OPDIV: i, LUA_OPIDIV: c, LUA_OPMOD: _, LUA_OPSHL: f, LUA_OPSHR: p, LUA_OPUNM: L, constant_types: { LUA_TBOOLEAN: h, LUA_TLIGHTUSERDATA: d, LUA_TLNGSTR: A, LUA_TNIL: g, LUA_TNUMFLT: T, LUA_TNUMINT: x, LUA_TTABLE: b }, to_luastring: O } = n(1), { lua_assert: k } = n(4), v = n(20), E = n(6), U = n(16), m = n(23), N = n(9), R = n(15), S = U.OpCodesI, w = E.TValue, I = { OPR_ADD: 0, OPR_SUB: 1, OPR_MUL: 2, OPR_MOD: 3, OPR_POW: 4, OPR_DIV: 5, OPR_IDIV: 6, OPR_BAND: 7, OPR_BOR: 8, OPR_BXOR: 9, OPR_SHL: 10, OPR_SHR: 11, OPR_CONCAT: 12, OPR_EQ: 13, OPR_LT: 14, OPR_LE: 15, OPR_NE: 16, OPR_GT: 17, OPR_GE: 18, OPR_AND: 19, OPR_OR: 20, OPR_NOBINOPR: 21 }, y = { OPR_MINUS: 0, OPR_BNOT: 1, OPR_NOT: 2, OPR_LEN: 3, OPR_NOUNOPR: 4 }, M = function(t2) {
          return t2.t !== t2.f;
        }, P = function(t2, e2) {
          let n2 = m.expkind;
          if (M(t2)) return false;
          switch (t2.k) {
            case n2.VKINT:
              return !e2 || new w(x, t2.u.ival);
            case n2.VKFLT:
              return !e2 || new w(T, t2.u.nval);
            default:
              return false;
          }
        }, C = function(t2, e2, n2) {
          let r2, a2 = e2 + n2 - 1;
          if (t2.pc > t2.lasttarget && (r2 = t2.f.code[t2.pc - 1]).opcode === S.OP_LOADNIL) {
            let t3 = r2.A, n3 = t3 + r2.B;
            if (t3 <= e2 && e2 <= n3 + 1 || e2 <= t3 && t3 <= a2 + 1) return t3 < e2 && (e2 = t3), n3 > a2 && (a2 = n3), U.SETARG_A(r2, e2), void U.SETARG_B(r2, a2 - e2);
          }
          Q(t2, S.OP_LOADNIL, e2, n2 - 1, 0);
        }, D = function(t2, e2) {
          return t2.f.code[e2.u.info];
        }, V = function(t2, e2) {
          let n2 = t2.f.code[e2].sBx;
          return -1 === n2 ? -1 : e2 + 1 + n2;
        }, B = function(t2, e2, n2) {
          let r2 = t2.f.code[e2], a2 = n2 - (e2 + 1);
          k(-1 !== n2), Math.abs(a2) > U.MAXARG_sBx && v.luaX_syntaxerror(t2.ls, O("control structure too long", true)), U.SETARG_sBx(r2, a2);
        }, G = function(t2, e2, n2) {
          if (-1 === n2) return e2;
          if (-1 === e2) e2 = n2;
          else {
            let r2 = e2, a2 = V(t2, r2);
            for (; -1 !== a2; ) a2 = V(t2, r2 = a2);
            B(t2, r2, n2);
          }
          return e2;
        }, K = function(t2) {
          let e2 = t2.jpc;
          t2.jpc = -1;
          let n2 = tt(t2, S.OP_JMP, 0, -1);
          return n2 = G(t2, n2, e2);
        }, F = function(t2, e2, n2, r2, a2) {
          return Q(t2, e2, n2, r2, a2), K(t2);
        }, j = function(t2) {
          return t2.lasttarget = t2.pc, t2.pc;
        }, H = function(t2, e2) {
          return e2 >= 1 && U.testTMode(t2.f.code[e2 - 1].opcode) ? e2 - 1 : e2;
        }, X = function(t2, e2) {
          return t2.f.code[H(t2, e2)];
        }, z = function(t2, e2, n2) {
          let r2 = H(t2, e2), a2 = t2.f.code[r2];
          return a2.opcode === S.OP_TESTSET && (n2 !== U.NO_REG && n2 !== a2.B ? U.SETARG_A(a2, n2) : t2.f.code[r2] = U.CREATE_ABC(S.OP_TEST, a2.B, 0, a2.C), true);
        }, Y = function(t2, e2) {
          for (; -1 !== e2; e2 = V(t2, e2)) z(t2, e2, U.NO_REG);
        }, J = function(t2, e2, n2, r2, a2) {
          for (; -1 !== e2; ) {
            let u2 = V(t2, e2);
            z(t2, e2, r2) ? B(t2, e2, n2) : B(t2, e2, a2), e2 = u2;
          }
        }, Z = function(t2, e2) {
          j(t2), t2.jpc = G(t2, t2.jpc, e2);
        }, q = function(t2, e2, n2) {
          n2 === t2.pc ? Z(t2, e2) : (k(n2 < t2.pc), J(t2, e2, n2, U.NO_REG, n2));
        }, W = function(t2, e2) {
          let n2 = t2.f;
          return (function(t3) {
            J(t3, t3.jpc, t3.pc, U.NO_REG, t3.pc), t3.jpc = -1;
          })(t2), n2.code[t2.pc] = e2, n2.lineinfo[t2.pc] = t2.ls.lastline, t2.pc++;
        }, Q = function(t2, e2, n2, r2, a2) {
          return k(U.getOpMode(e2) === U.iABC), k(U.getBMode(e2) !== U.OpArgN || 0 === r2), k(U.getCMode(e2) !== U.OpArgN || 0 === a2), k(n2 <= U.MAXARG_A && r2 <= U.MAXARG_B && a2 <= U.MAXARG_C), W(t2, U.CREATE_ABC(e2, n2, r2, a2));
        }, $ = function(t2, e2, n2, r2) {
          return k(U.getOpMode(e2) === U.iABx || U.getOpMode(e2) === U.iAsBx), k(U.getCMode(e2) === U.OpArgN), k(n2 <= U.MAXARG_A && r2 <= U.MAXARG_Bx), W(t2, U.CREATE_ABx(e2, n2, r2));
        }, tt = function(t2, e2, n2, r2) {
          return $(t2, e2, n2, r2 + U.MAXARG_sBx);
        }, et = function(t2, e2) {
          return k(e2 <= U.MAXARG_Ax), W(t2, U.CREATE_Ax(S.OP_EXTRAARG, e2));
        }, nt = function(t2, e2, n2) {
          if (n2 <= U.MAXARG_Bx) return $(t2, S.OP_LOADK, e2, n2);
          {
            let r2 = $(t2, S.OP_LOADKX, e2, 0);
            return et(t2, n2), r2;
          }
        }, rt = function(t2, e2) {
          let n2 = t2.freereg + e2;
          n2 > t2.f.maxstacksize && (n2 >= 255 && v.luaX_syntaxerror(t2.ls, O("function or expression needs too many registers", true)), t2.f.maxstacksize = n2);
        }, at = function(t2, e2) {
          rt(t2, e2), t2.freereg += e2;
        }, ut = function(t2, e2) {
          !U.ISK(e2) && e2 >= t2.nactvar && (t2.freereg--, k(e2 === t2.freereg));
        }, lt = function(t2, e2) {
          e2.k === m.expkind.VNONRELOC && ut(t2, e2.u.info);
        }, st = function(t2, e2, n2) {
          let r2 = e2.k === m.expkind.VNONRELOC ? e2.u.info : -1, a2 = n2.k === m.expkind.VNONRELOC ? n2.u.info : -1;
          r2 > a2 ? (ut(t2, r2), ut(t2, a2)) : (ut(t2, a2), ut(t2, r2));
        }, ot = function(t2, e2, n2) {
          let r2 = t2.f, a2 = N.luaH_get(t2.L, t2.ls.h, e2);
          if (a2.ttisinteger()) {
            let e3 = a2.value;
            if (e3 < t2.nk && r2.k[e3].ttype() === n2.ttype() && r2.k[e3].value === n2.value) return e3;
          }
          let u2 = t2.nk;
          return N.luaH_setfrom(t2.L, t2.ls.h, e2, new E.TValue(x, u2)), r2.k[u2] = n2, t2.nk++, u2;
        }, it = function(t2, e2) {
          let n2 = new w(d, e2), r2 = new w(x, e2);
          return ot(t2, n2, r2);
        }, ct = function(t2, e2) {
          let n2 = new w(T, e2);
          return ot(t2, n2, n2);
        }, _t = function(t2, e2) {
          let n2 = new w(h, e2);
          return ot(t2, n2, n2);
        }, ft = function(t2, e2, n2) {
          let a2 = m.expkind;
          if (e2.k === a2.VCALL) U.SETARG_C(D(t2, e2), n2 + 1);
          else if (e2.k === a2.VVARARG) {
            let r2 = D(t2, e2);
            U.SETARG_B(r2, n2 + 1), U.SETARG_A(r2, t2.freereg), at(t2, 1);
          } else k(n2 === r);
        }, pt = function(t2, e2) {
          let n2 = m.expkind;
          e2.k === n2.VCALL ? (k(2 === D(t2, e2).C), e2.k = n2.VNONRELOC, e2.u.info = D(t2, e2).A) : e2.k === n2.VVARARG && (U.SETARG_B(D(t2, e2), 2), e2.k = n2.VRELOCABLE);
        }, Lt = function(t2, e2) {
          let n2 = m.expkind;
          switch (e2.k) {
            case n2.VLOCAL:
              e2.k = n2.VNONRELOC;
              break;
            case n2.VUPVAL:
              e2.u.info = Q(t2, S.OP_GETUPVAL, 0, e2.u.info, 0), e2.k = n2.VRELOCABLE;
              break;
            case n2.VINDEXED: {
              let r2;
              ut(t2, e2.u.ind.idx), e2.u.ind.vt === n2.VLOCAL ? (ut(t2, e2.u.ind.t), r2 = S.OP_GETTABLE) : (k(e2.u.ind.vt === n2.VUPVAL), r2 = S.OP_GETTABUP), e2.u.info = Q(t2, r2, 0, e2.u.ind.t, e2.u.ind.idx), e2.k = n2.VRELOCABLE;
              break;
            }
            case n2.VVARARG:
            case n2.VCALL:
              pt(t2, e2);
          }
        }, ht = function(t2, e2, n2, r2) {
          return j(t2), Q(t2, S.OP_LOADBOOL, e2, n2, r2);
        }, dt = function(t2, e2, n2) {
          let r2 = m.expkind;
          switch (Lt(t2, e2), e2.k) {
            case r2.VNIL:
              C(t2, n2, 1);
              break;
            case r2.VFALSE:
            case r2.VTRUE:
              Q(t2, S.OP_LOADBOOL, n2, e2.k === r2.VTRUE, 0);
              break;
            case r2.VK:
              nt(t2, n2, e2.u.info);
              break;
            case r2.VKFLT:
              nt(t2, n2, ct(t2, e2.u.nval));
              break;
            case r2.VKINT:
              nt(t2, n2, it(t2, e2.u.ival));
              break;
            case r2.VRELOCABLE: {
              let r3 = D(t2, e2);
              U.SETARG_A(r3, n2);
              break;
            }
            case r2.VNONRELOC:
              n2 !== e2.u.info && Q(t2, S.OP_MOVE, n2, e2.u.info, 0);
              break;
            default:
              return void k(e2.k === r2.VJMP);
          }
          e2.u.info = n2, e2.k = r2.VNONRELOC;
        }, At = function(t2, e2) {
          e2.k !== m.expkind.VNONRELOC && (at(t2, 1), dt(t2, e2, t2.freereg - 1));
        }, gt = function(t2, e2) {
          for (; -1 !== e2; e2 = V(t2, e2)) {
            if (X(t2, e2).opcode !== S.OP_TESTSET) return true;
          }
          return false;
        }, Tt = function(t2, e2, n2) {
          let r2 = m.expkind;
          if (dt(t2, e2, n2), e2.k === r2.VJMP && (e2.t = G(t2, e2.t, e2.u.info)), M(e2)) {
            let a2, u2 = -1, l2 = -1;
            if (gt(t2, e2.t) || gt(t2, e2.f)) {
              let a3 = e2.k === r2.VJMP ? -1 : K(t2);
              u2 = ht(t2, n2, 0, 1), l2 = ht(t2, n2, 1, 0), Z(t2, a3);
            }
            a2 = j(t2), J(t2, e2.f, a2, n2, u2), J(t2, e2.t, a2, n2, l2);
          }
          e2.f = e2.t = -1, e2.u.info = n2, e2.k = r2.VNONRELOC;
        }, xt = function(t2, e2) {
          Lt(t2, e2), lt(t2, e2), at(t2, 1), Tt(t2, e2, t2.freereg - 1);
        }, bt = function(t2, e2) {
          if (Lt(t2, e2), e2.k === m.expkind.VNONRELOC) {
            if (!M(e2)) return e2.u.info;
            if (e2.u.info >= t2.nactvar) return Tt(t2, e2, e2.u.info), e2.u.info;
          }
          return xt(t2, e2), e2.u.info;
        }, Ot = function(t2, e2) {
          M(e2) ? bt(t2, e2) : Lt(t2, e2);
        }, kt = function(t2, e2) {
          let n2 = m.expkind, r2 = false;
          switch (Ot(t2, e2), e2.k) {
            case n2.VTRUE:
              e2.u.info = _t(t2, true), r2 = true;
              break;
            case n2.VFALSE:
              e2.u.info = _t(t2, false), r2 = true;
              break;
            case n2.VNIL:
              e2.u.info = (function(t3) {
                let e3 = new w(g, null), n3 = new w(b, t3.ls.h);
                return ot(t3, n3, e3);
              })(t2), r2 = true;
              break;
            case n2.VKINT:
              e2.u.info = it(t2, e2.u.ival), r2 = true;
              break;
            case n2.VKFLT:
              e2.u.info = ct(t2, e2.u.nval), r2 = true;
              break;
            case n2.VK:
              r2 = true;
          }
          return r2 && (e2.k = n2.VK, e2.u.info <= U.MAXINDEXRK) ? U.RKASK(e2.u.info) : bt(t2, e2);
        }, vt = function(t2, e2) {
          let n2 = X(t2, e2.u.info);
          k(U.testTMode(n2.opcode) && n2.opcode !== S.OP_TESTSET && n2.opcode !== S.OP_TEST), U.SETARG_A(n2, !n2.A);
        }, Et = function(t2, e2, n2) {
          if (e2.k === m.expkind.VRELOCABLE) {
            let r2 = D(t2, e2);
            if (r2.opcode === S.OP_NOT) return t2.pc--, F(t2, S.OP_TEST, r2.B, 0, !n2);
          }
          return At(t2, e2), lt(t2, e2), F(t2, S.OP_TESTSET, U.NO_REG, e2.u.info, n2);
        }, Ut = function(t2, e2) {
          let n2, r2 = m.expkind;
          switch (Lt(t2, e2), e2.k) {
            case r2.VJMP:
              vt(t2, e2), n2 = e2.u.info;
              break;
            case r2.VK:
            case r2.VKFLT:
            case r2.VKINT:
            case r2.VTRUE:
              n2 = -1;
              break;
            default:
              n2 = Et(t2, e2, 0);
          }
          e2.f = G(t2, e2.f, n2), Z(t2, e2.t), e2.t = -1;
        }, mt = function(t2, e2) {
          let n2, r2 = m.expkind;
          switch (Lt(t2, e2), e2.k) {
            case r2.VJMP:
              n2 = e2.u.info;
              break;
            case r2.VNIL:
            case r2.VFALSE:
              n2 = -1;
              break;
            default:
              n2 = Et(t2, e2, 1);
          }
          e2.t = G(t2, e2.t, n2), Z(t2, e2.f), e2.f = -1;
        }, Nt = function(t2, e2, n2) {
          let r2, a2, L2 = m.expkind;
          if (!(r2 = P(e2, true)) || !(a2 = P(n2, true)) || !(function(t3, e3, n3) {
            switch (t3) {
              case u:
              case s:
              case o:
              case f:
              case p:
              case l:
                return false !== R.tointeger(e3) && false !== R.tointeger(n3);
              case i:
              case c:
              case _:
                return 0 !== n3.value;
              default:
                return 1;
            }
          })(t2, r2, a2)) return 0;
          let h2 = new w();
          if (E.luaO_arith(null, t2, r2, a2, h2), h2.ttisinteger()) e2.k = L2.VKINT, e2.u.ival = h2.value;
          else {
            let t3 = h2.value;
            if (isNaN(t3) || 0 === t3) return false;
            e2.k = L2.VKFLT, e2.u.nval = t3;
          }
          return true;
        }, Rt = function(t2, e2, n2, r2, a2) {
          let u2 = kt(t2, r2), l2 = kt(t2, n2);
          st(t2, n2, r2), n2.u.info = Q(t2, e2, 0, l2, u2), n2.k = m.expkind.VRELOCABLE, St(t2, a2);
        }, St = function(t2, e2) {
          t2.f.lineinfo[t2.pc - 1] = e2;
        };
        t.exports.BinOpr = I, t.exports.NO_JUMP = -1, t.exports.UnOpr = y, t.exports.getinstruction = D, t.exports.luaK_checkstack = rt, t.exports.luaK_code = W, t.exports.luaK_codeABC = Q, t.exports.luaK_codeABx = $, t.exports.luaK_codeAsBx = tt, t.exports.luaK_codek = nt, t.exports.luaK_concat = G, t.exports.luaK_dischargevars = Lt, t.exports.luaK_exp2RK = kt, t.exports.luaK_exp2anyreg = bt, t.exports.luaK_exp2anyregup = function(t2, e2) {
          (e2.k !== m.expkind.VUPVAL || M(e2)) && bt(t2, e2);
        }, t.exports.luaK_exp2nextreg = xt, t.exports.luaK_exp2val = Ot, t.exports.luaK_fixline = St, t.exports.luaK_getlabel = j, t.exports.luaK_goiffalse = mt, t.exports.luaK_goiftrue = Ut, t.exports.luaK_indexed = function(t2, e2, n2) {
          let r2 = m.expkind;
          k(!M(e2) && (m.vkisinreg(e2.k) || e2.k === r2.VUPVAL)), e2.u.ind.t = e2.u.info, e2.u.ind.idx = kt(t2, n2), e2.u.ind.vt = e2.k === r2.VUPVAL ? r2.VUPVAL : r2.VLOCAL, e2.k = r2.VINDEXED;
        }, t.exports.luaK_infix = function(t2, e2, n2) {
          switch (e2) {
            case I.OPR_AND:
              Ut(t2, n2);
              break;
            case I.OPR_OR:
              mt(t2, n2);
              break;
            case I.OPR_CONCAT:
              xt(t2, n2);
              break;
            case I.OPR_ADD:
            case I.OPR_SUB:
            case I.OPR_MUL:
            case I.OPR_DIV:
            case I.OPR_IDIV:
            case I.OPR_MOD:
            case I.OPR_POW:
            case I.OPR_BAND:
            case I.OPR_BOR:
            case I.OPR_BXOR:
            case I.OPR_SHL:
            case I.OPR_SHR:
              P(n2, false) || kt(t2, n2);
              break;
            default:
              kt(t2, n2);
          }
        }, t.exports.luaK_intK = it, t.exports.luaK_jump = K, t.exports.luaK_jumpto = function(t2, e2) {
          return q(t2, K(t2), e2);
        }, t.exports.luaK_nil = C, t.exports.luaK_numberK = ct, t.exports.luaK_patchclose = function(t2, e2, n2) {
          for (n2++; -1 !== e2; e2 = V(t2, e2)) {
            let r2 = t2.f.code[e2];
            k(r2.opcode === S.OP_JMP && (0 === r2.A || r2.A >= n2)), U.SETARG_A(r2, n2);
          }
        }, t.exports.luaK_patchlist = q, t.exports.luaK_patchtohere = Z, t.exports.luaK_posfix = function(t2, e2, n2, r2, u2) {
          let l2 = m.expkind;
          switch (e2) {
            case I.OPR_AND:
              k(-1 === n2.t), Lt(t2, r2), r2.f = G(t2, r2.f, n2.f), n2.to(r2);
              break;
            case I.OPR_OR:
              k(-1 === n2.f), Lt(t2, r2), r2.t = G(t2, r2.t, n2.t), n2.to(r2);
              break;
            case I.OPR_CONCAT: {
              Ot(t2, r2);
              let e3 = D(t2, r2);
              r2.k === l2.VRELOCABLE && e3.opcode === S.OP_CONCAT ? (k(n2.u.info === e3.B - 1), lt(t2, n2), U.SETARG_B(e3, n2.u.info), n2.k = l2.VRELOCABLE, n2.u.info = r2.u.info) : (xt(t2, r2), Rt(t2, S.OP_CONCAT, n2, r2, u2));
              break;
            }
            case I.OPR_ADD:
            case I.OPR_SUB:
            case I.OPR_MUL:
            case I.OPR_DIV:
            case I.OPR_IDIV:
            case I.OPR_MOD:
            case I.OPR_POW:
            case I.OPR_BAND:
            case I.OPR_BOR:
            case I.OPR_BXOR:
            case I.OPR_SHL:
            case I.OPR_SHR:
              Nt(e2 + a, n2, r2) || Rt(t2, e2 + S.OP_ADD, n2, r2, u2);
              break;
            case I.OPR_EQ:
            case I.OPR_LT:
            case I.OPR_LE:
            case I.OPR_NE:
            case I.OPR_GT:
            case I.OPR_GE:
              !(function(t3, e3, n3, r3) {
                let a2, u3 = m.expkind;
                n3.k === u3.VK ? a2 = U.RKASK(n3.u.info) : (k(n3.k === u3.VNONRELOC), a2 = n3.u.info);
                let l3 = kt(t3, r3);
                switch (st(t3, n3, r3), e3) {
                  case I.OPR_NE:
                    n3.u.info = F(t3, S.OP_EQ, 0, a2, l3);
                    break;
                  case I.OPR_GT:
                  case I.OPR_GE: {
                    let r4 = e3 - I.OPR_NE + S.OP_EQ;
                    n3.u.info = F(t3, r4, 1, l3, a2);
                    break;
                  }
                  default: {
                    let r4 = e3 - I.OPR_EQ + S.OP_EQ;
                    n3.u.info = F(t3, r4, 1, a2, l3);
                    break;
                  }
                }
                n3.k = u3.VJMP;
              })(t2, e2, n2, r2);
          }
          return n2;
        }, t.exports.luaK_prefix = function(t2, e2, n2, r2) {
          let a2 = new m.expdesc();
          switch (a2.k = m.expkind.VKINT, a2.u.ival = a2.u.nval = a2.u.info = 0, a2.t = -1, a2.f = -1, e2) {
            case y.OPR_MINUS:
            case y.OPR_BNOT:
              if (Nt(e2 + L, n2, a2)) break;
            case y.OPR_LEN:
              !(function(t3, e3, n3, r3) {
                let a3 = bt(t3, n3);
                lt(t3, n3), n3.u.info = Q(t3, e3, 0, a3, 0), n3.k = m.expkind.VRELOCABLE, St(t3, r3);
              })(t2, e2 + S.OP_UNM, n2, r2);
              break;
            case y.OPR_NOT:
              !(function(t3, e3) {
                let n3 = m.expkind;
                switch (Lt(t3, e3), e3.k) {
                  case n3.VNIL:
                  case n3.VFALSE:
                    e3.k = n3.VTRUE;
                    break;
                  case n3.VK:
                  case n3.VKFLT:
                  case n3.VKINT:
                  case n3.VTRUE:
                    e3.k = n3.VFALSE;
                    break;
                  case n3.VJMP:
                    vt(t3, e3);
                    break;
                  case n3.VRELOCABLE:
                  case n3.VNONRELOC:
                    At(t3, e3), lt(t3, e3), e3.u.info = Q(t3, S.OP_NOT, 0, e3.u.info, 0), e3.k = n3.VRELOCABLE;
                }
                {
                  let t4 = e3.f;
                  e3.f = e3.t, e3.t = t4;
                }
                Y(t3, e3.f), Y(t3, e3.t);
              })(t2, n2);
          }
        }, t.exports.luaK_reserveregs = at, t.exports.luaK_ret = function(t2, e2, n2) {
          Q(t2, S.OP_RETURN, e2, n2 + 1, 0);
        }, t.exports.luaK_self = function(t2, e2, n2) {
          bt(t2, e2);
          let r2 = e2.u.info;
          lt(t2, e2), e2.u.info = t2.freereg, e2.k = m.expkind.VNONRELOC, at(t2, 2), Q(t2, S.OP_SELF, e2.u.info, r2, kt(t2, n2)), lt(t2, n2);
        }, t.exports.luaK_setlist = function(t2, e2, n2, a2) {
          let u2 = (n2 - 1) / U.LFIELDS_PER_FLUSH + 1, l2 = a2 === r ? 0 : a2;
          k(0 !== a2 && a2 <= U.LFIELDS_PER_FLUSH), u2 <= U.MAXARG_C ? Q(t2, S.OP_SETLIST, e2, l2, u2) : u2 <= U.MAXARG_Ax ? (Q(t2, S.OP_SETLIST, e2, l2, 0), et(t2, u2)) : v.luaX_syntaxerror(t2.ls, O("constructor too long", true)), t2.freereg = e2 + 1;
        }, t.exports.luaK_setmultret = function(t2, e2) {
          ft(t2, e2, r);
        }, t.exports.luaK_setoneret = pt, t.exports.luaK_setreturns = ft, t.exports.luaK_storevar = function(t2, e2, n2) {
          let r2 = m.expkind;
          switch (e2.k) {
            case r2.VLOCAL:
              return lt(t2, n2), void Tt(t2, n2, e2.u.info);
            case r2.VUPVAL: {
              let r3 = bt(t2, n2);
              Q(t2, S.OP_SETUPVAL, r3, e2.u.info, 0);
              break;
            }
            case r2.VINDEXED: {
              let a2 = e2.u.ind.vt === r2.VLOCAL ? S.OP_SETTABLE : S.OP_SETTABUP, u2 = kt(t2, n2);
              Q(t2, a2, e2.u.ind.t, e2.u.ind.idx, u2);
              break;
            }
          }
          lt(t2, n2);
        }, t.exports.luaK_stringK = function(t2, e2) {
          let n2 = new w(A, e2);
          return ot(t2, n2, n2);
        };
      }, function(t, e, n) {
        "use strict";
        const { LUA_SIGNATURE: r, constant_types: { LUA_TBOOLEAN: a, LUA_TLNGSTR: u, LUA_TNIL: l, LUA_TNUMFLT: s, LUA_TNUMINT: o, LUA_TSHRSTR: i }, thread_status: { LUA_ERRSYNTAX: c }, is_luastring: _, luastring_eq: f, to_luastring: p } = n(1), L = n(8), h = n(13), d = n(6), { MAXARG_sBx: A, POS_A: g, POS_Ax: T, POS_B: x, POS_Bx: b, POS_C: O, POS_OP: k, SIZE_A: v, SIZE_Ax: E, SIZE_B: U, SIZE_Bx: m, SIZE_C: N, SIZE_OP: R } = n(16), { lua_assert: S } = n(4), { luaS_bless: w } = n(10), { luaZ_read: I, ZIO: y } = n(19);
        let M = [25, 147, 13, 10, 26, 10];
        class P {
          constructor(t2, e2, n2) {
            this.intSize = 4, this.size_tSize = 4, this.instructionSize = 4, this.integerSize = 4, this.numberSize = 8, S(e2 instanceof y, "BytecodeParser only operates on a ZIO"), S(_(n2)), 64 === n2[0] || 61 === n2[0] ? this.name = n2.subarray(1) : n2[0] == r[0] ? this.name = p("binary string", true) : this.name = n2, this.L = t2, this.Z = e2, this.arraybuffer = new ArrayBuffer(Math.max(this.intSize, this.size_tSize, this.instructionSize, this.integerSize, this.numberSize)), this.dv = new DataView(this.arraybuffer), this.u8 = new Uint8Array(this.arraybuffer);
          }
          read(t2) {
            let e2 = new Uint8Array(t2);
            return 0 !== I(this.Z, e2, 0, t2) && this.error("truncated"), e2;
          }
          LoadByte() {
            return 0 !== I(this.Z, this.u8, 0, 1) && this.error("truncated"), this.u8[0];
          }
          LoadInt() {
            return 0 !== I(this.Z, this.u8, 0, this.intSize) && this.error("truncated"), this.dv.getInt32(0, true);
          }
          LoadNumber() {
            return 0 !== I(this.Z, this.u8, 0, this.numberSize) && this.error("truncated"), this.dv.getFloat64(0, true);
          }
          LoadInteger() {
            return 0 !== I(this.Z, this.u8, 0, this.integerSize) && this.error("truncated"), this.dv.getInt32(0, true);
          }
          LoadSize_t() {
            return this.LoadInteger();
          }
          LoadString() {
            let t2 = this.LoadByte();
            return 255 === t2 && (t2 = this.LoadSize_t()), 0 === t2 ? null : w(this.L, this.read(t2 - 1));
          }
          static MASK1(t2, e2) {
            return ~(-1 << t2) << e2;
          }
          LoadCode(t2) {
            let e2 = this.LoadInt(), n2 = P;
            for (let r2 = 0; r2 < e2; r2++) {
              0 !== I(this.Z, this.u8, 0, this.instructionSize) && this.error("truncated");
              let e3 = this.dv.getUint32(0, true);
              t2.code[r2] = { code: e3, opcode: e3 >> k & n2.MASK1(R, 0), A: e3 >> g & n2.MASK1(v, 0), B: e3 >> x & n2.MASK1(U, 0), C: e3 >> O & n2.MASK1(N, 0), Bx: e3 >> b & n2.MASK1(m, 0), Ax: e3 >> T & n2.MASK1(E, 0), sBx: (e3 >> b & n2.MASK1(m, 0)) - A };
            }
          }
          LoadConstants(t2) {
            let e2 = this.LoadInt();
            for (let n2 = 0; n2 < e2; n2++) {
              let e3 = this.LoadByte();
              switch (e3) {
                case l:
                  t2.k.push(new d.TValue(l, null));
                  break;
                case a:
                  t2.k.push(new d.TValue(a, 0 !== this.LoadByte()));
                  break;
                case s:
                  t2.k.push(new d.TValue(s, this.LoadNumber()));
                  break;
                case o:
                  t2.k.push(new d.TValue(o, this.LoadInteger()));
                  break;
                case i:
                case u:
                  t2.k.push(new d.TValue(u, this.LoadString()));
                  break;
                default:
                  this.error(`unrecognized constant '${e3}'`);
              }
            }
          }
          LoadProtos(t2) {
            let e2 = this.LoadInt();
            for (let n2 = 0; n2 < e2; n2++) t2.p[n2] = new h.Proto(this.L), this.LoadFunction(t2.p[n2], t2.source);
          }
          LoadUpvalues(t2) {
            let e2 = this.LoadInt();
            for (let n2 = 0; n2 < e2; n2++) t2.upvalues[n2] = { name: null, instack: this.LoadByte(), idx: this.LoadByte() };
          }
          LoadDebug(t2) {
            let e2 = this.LoadInt();
            for (let n2 = 0; n2 < e2; n2++) t2.lineinfo[n2] = this.LoadInt();
            e2 = this.LoadInt();
            for (let n2 = 0; n2 < e2; n2++) t2.locvars[n2] = { varname: this.LoadString(), startpc: this.LoadInt(), endpc: this.LoadInt() };
            e2 = this.LoadInt();
            for (let n2 = 0; n2 < e2; n2++) t2.upvalues[n2].name = this.LoadString();
          }
          LoadFunction(t2, e2) {
            t2.source = this.LoadString(), null === t2.source && (t2.source = e2), t2.linedefined = this.LoadInt(), t2.lastlinedefined = this.LoadInt(), t2.numparams = this.LoadByte(), t2.is_vararg = 0 !== this.LoadByte(), t2.maxstacksize = this.LoadByte(), this.LoadCode(t2), this.LoadConstants(t2), this.LoadUpvalues(t2), this.LoadProtos(t2), this.LoadDebug(t2);
          }
          checkliteral(t2, e2) {
            let n2 = this.read(t2.length);
            f(n2, t2) || this.error(e2);
          }
          checkHeader() {
            this.checkliteral(r.subarray(1), "not a"), 83 !== this.LoadByte() && this.error("version mismatch in"), 0 !== this.LoadByte() && this.error("format mismatch in"), this.checkliteral(M, "corrupted"), this.intSize = this.LoadByte(), this.size_tSize = this.LoadByte(), this.instructionSize = this.LoadByte(), this.integerSize = this.LoadByte(), this.numberSize = this.LoadByte(), this.checksize(this.intSize, 4, "int"), this.checksize(this.size_tSize, 4, "size_t"), this.checksize(this.instructionSize, 4, "instruction"), this.checksize(this.integerSize, 4, "integer"), this.checksize(this.numberSize, 8, "number"), 22136 !== this.LoadInteger() && this.error("endianness mismatch in"), 370.5 !== this.LoadNumber() && this.error("float format mismatch in");
          }
          error(t2) {
            d.luaO_pushfstring(this.L, p("%s: %s precompiled chunk"), this.name, p(t2)), L.luaD_throw(this.L, c);
          }
          checksize(t2, e2, n2) {
            t2 !== e2 && this.error(`${n2} size mismatch in`);
          }
        }
        t.exports.luaU_undump = function(t2, e2, n2) {
          let r2 = new P(t2, e2, n2);
          r2.checkHeader();
          let a2 = h.luaF_newLclosure(t2, r2.LoadByte());
          return L.luaD_inctop(t2), t2.stack[t2.top - 1].setclLvalue(a2), a2.p = new h.Proto(t2), r2.LoadFunction(a2.p, null), S(a2.nupvalues === a2.p.upvalues.length), a2;
        };
      }, function(t, e, n) {
        "use strict";
        const { LUA_SIGNATURE: r, LUA_VERSION_MAJOR: a, LUA_VERSION_MINOR: u, constant_types: { LUA_TBOOLEAN: l, LUA_TLNGSTR: s, LUA_TNIL: o, LUA_TNUMFLT: i, LUA_TNUMINT: c, LUA_TSHRSTR: _ }, luastring_of: f } = n(1), p = f(25, 147, 13, 10, 26, 10), L = 16 * Number(a) + Number(u);
        const h = function(t2, e2, n2) {
          0 === n2.status && e2 > 0 && (n2.status = n2.writer(n2.L, t2, e2, n2.data));
        }, d = function(t2, e2) {
          h(f(t2), 1, e2);
        }, A = function(t2, e2) {
          let n2 = new ArrayBuffer(4);
          new DataView(n2).setInt32(0, t2, true);
          let r2 = new Uint8Array(n2);
          h(r2, 4, e2);
        }, g = function(t2, e2) {
          let n2 = new ArrayBuffer(4);
          new DataView(n2).setInt32(0, t2, true);
          let r2 = new Uint8Array(n2);
          h(r2, 4, e2);
        }, T = function(t2, e2) {
          let n2 = new ArrayBuffer(8);
          new DataView(n2).setFloat64(0, t2, true);
          let r2 = new Uint8Array(n2);
          h(r2, 8, e2);
        }, x = function(t2, e2) {
          if (null === t2) d(0, e2);
          else {
            let n2 = t2.tsslen() + 1, r2 = t2.getstr();
            n2 < 255 ? d(n2, e2) : (d(255, e2), g(n2, e2)), h(r2, n2 - 1, e2);
          }
        }, b = function(t2, e2, n2) {
          n2.strip || t2.source === e2 ? x(null, n2) : x(t2.source, n2), A(t2.linedefined, n2), A(t2.lastlinedefined, n2), d(t2.numparams, n2), d(t2.is_vararg ? 1 : 0, n2), d(t2.maxstacksize, n2), (function(t3, e3) {
            let n3 = t3.code.map((t4) => t4.code);
            A(n3.length, e3);
            for (let t4 = 0; t4 < n3.length; t4++) A(n3[t4], e3);
          })(t2, n2), (function(t3, e3) {
            let n3 = t3.k.length;
            A(n3, e3);
            for (let r2 = 0; r2 < n3; r2++) {
              let n4 = t3.k[r2];
              switch (d(n4.ttype(), e3), n4.ttype()) {
                case o:
                  break;
                case l:
                  d(n4.value ? 1 : 0, e3);
                  break;
                case i:
                  T(n4.value, e3);
                  break;
                case c:
                  g(n4.value, e3);
                  break;
                case _:
                case s:
                  x(n4.tsvalue(), e3);
              }
            }
          })(t2, n2), (function(t3, e3) {
            let n3 = t3.upvalues.length;
            A(n3, e3);
            for (let r2 = 0; r2 < n3; r2++) d(t3.upvalues[r2].instack ? 1 : 0, e3), d(t3.upvalues[r2].idx, e3);
          })(t2, n2), (function(t3, e3) {
            let n3 = t3.p.length;
            A(n3, e3);
            for (let r2 = 0; r2 < n3; r2++) b(t3.p[r2], t3.source, e3);
          })(t2, n2), (function(t3, e3) {
            let n3 = e3.strip ? 0 : t3.lineinfo.length;
            A(n3, e3);
            for (let r2 = 0; r2 < n3; r2++) A(t3.lineinfo[r2], e3);
            n3 = e3.strip ? 0 : t3.locvars.length, A(n3, e3);
            for (let r2 = 0; r2 < n3; r2++) x(t3.locvars[r2].varname, e3), A(t3.locvars[r2].startpc, e3), A(t3.locvars[r2].endpc, e3);
            n3 = e3.strip ? 0 : t3.upvalues.length, A(n3, e3);
            for (let r2 = 0; r2 < n3; r2++) x(t3.upvalues[r2].name, e3);
          })(t2, n2);
        };
        t.exports.luaU_dump = function(t2, e2, n2, a2, u2) {
          let l2 = new class {
            constructor() {
              this.L = null, this.write = null, this.data = null, this.strip = NaN, this.status = NaN;
            }
          }();
          return l2.L = t2, l2.writer = n2, l2.data = a2, l2.strip = u2, l2.status = 0, (function(t3) {
            h(r, r.length, t3), d(L, t3), d(0, t3), h(p, p.length, t3), d(4, t3), d(4, t3), d(4, t3), d(4, t3), d(8, t3), g(22136, t3), T(370.5, t3);
          })(l2), d(e2.upvalues.length, l2), b(e2, null, l2), l2.status;
        };
      }, function(t, e, n) {
        var r;
        !(function() {
          "use strict";
          var a = { not_string: /[^s]/, not_bool: /[^t]/, not_type: /[^T]/, not_primitive: /[^v]/, number: /[diefg]/, numeric_arg: /[bcdiefguxX]/, json: /[j]/, not_json: /[^j]/, text: /^[^\x25]+/, modulo: /^\x25{2}/, placeholder: /^\x25(?:([1-9]\d*)\$|\(([^\)]+)\))?(\+)?(0|'[^$])?(-)?(\d+)?(?:\.(\d+))?([b-gijostTuvxX])/, key: /^([a-z_][a-z_\d]*)/i, key_access: /^\.([a-z_][a-z_\d]*)/i, index_access: /^\[(\d+)\]/, sign: /^[\+\-]/ };
          function u(t2) {
            return (function(t3, e2) {
              var n2, r2, l2, s2, o, i, c, _, f, p = 1, L = t3.length, h = "";
              for (r2 = 0; r2 < L; r2++) if ("string" == typeof t3[r2]) h += t3[r2];
              else if (Array.isArray(t3[r2])) {
                if ((s2 = t3[r2])[2]) for (n2 = e2[p], l2 = 0; l2 < s2[2].length; l2++) {
                  if (!n2.hasOwnProperty(s2[2][l2])) throw new Error(u('[sprintf] property "%s" does not exist', s2[2][l2]));
                  n2 = n2[s2[2][l2]];
                }
                else n2 = s2[1] ? e2[s2[1]] : e2[p++];
                if (a.not_type.test(s2[8]) && a.not_primitive.test(s2[8]) && n2 instanceof Function && (n2 = n2()), a.numeric_arg.test(s2[8]) && "number" != typeof n2 && isNaN(n2)) throw new TypeError(u("[sprintf] expecting number but found %T", n2));
                switch (a.number.test(s2[8]) && (_ = n2 >= 0), s2[8]) {
                  case "b":
                    n2 = parseInt(n2, 10).toString(2);
                    break;
                  case "c":
                    n2 = String.fromCharCode(parseInt(n2, 10));
                    break;
                  case "d":
                  case "i":
                    n2 = parseInt(n2, 10);
                    break;
                  case "j":
                    n2 = JSON.stringify(n2, null, s2[6] ? parseInt(s2[6]) : 0);
                    break;
                  case "e":
                    n2 = s2[7] ? parseFloat(n2).toExponential(s2[7]) : parseFloat(n2).toExponential();
                    break;
                  case "f":
                    n2 = s2[7] ? parseFloat(n2).toFixed(s2[7]) : parseFloat(n2);
                    break;
                  case "g":
                    n2 = s2[7] ? String(Number(n2.toPrecision(s2[7]))) : parseFloat(n2);
                    break;
                  case "o":
                    n2 = (parseInt(n2, 10) >>> 0).toString(8);
                    break;
                  case "s":
                    n2 = String(n2), n2 = s2[7] ? n2.substring(0, s2[7]) : n2;
                    break;
                  case "t":
                    n2 = String(!!n2), n2 = s2[7] ? n2.substring(0, s2[7]) : n2;
                    break;
                  case "T":
                    n2 = Object.prototype.toString.call(n2).slice(8, -1).toLowerCase(), n2 = s2[7] ? n2.substring(0, s2[7]) : n2;
                    break;
                  case "u":
                    n2 = parseInt(n2, 10) >>> 0;
                    break;
                  case "v":
                    n2 = n2.valueOf(), n2 = s2[7] ? n2.substring(0, s2[7]) : n2;
                    break;
                  case "x":
                    n2 = (parseInt(n2, 10) >>> 0).toString(16);
                    break;
                  case "X":
                    n2 = (parseInt(n2, 10) >>> 0).toString(16).toUpperCase();
                }
                a.json.test(s2[8]) ? h += n2 : (!a.number.test(s2[8]) || _ && !s2[3] ? f = "" : (f = _ ? "+" : "-", n2 = n2.toString().replace(a.sign, "")), i = s2[4] ? "0" === s2[4] ? "0" : s2[4].charAt(1) : " ", c = s2[6] - (f + n2).length, o = s2[6] && c > 0 ? i.repeat(c) : "", h += s2[5] ? f + n2 + o : "0" === i ? f + o + n2 : o + f + n2);
              }
              return h;
            })((function(t3) {
              if (s[t3]) return s[t3];
              var e2, n2 = t3, r2 = [], u2 = 0;
              for (; n2; ) {
                if (null !== (e2 = a.text.exec(n2))) r2.push(e2[0]);
                else if (null !== (e2 = a.modulo.exec(n2))) r2.push("%");
                else {
                  if (null === (e2 = a.placeholder.exec(n2))) throw new SyntaxError("[sprintf] unexpected placeholder");
                  if (e2[2]) {
                    u2 |= 1;
                    var l2 = [], o = e2[2], i = [];
                    if (null === (i = a.key.exec(o))) throw new SyntaxError("[sprintf] failed to parse named argument key");
                    for (l2.push(i[1]); "" !== (o = o.substring(i[0].length)); ) if (null !== (i = a.key_access.exec(o))) l2.push(i[1]);
                    else {
                      if (null === (i = a.index_access.exec(o))) throw new SyntaxError("[sprintf] failed to parse named argument key");
                      l2.push(i[1]);
                    }
                    e2[2] = l2;
                  } else u2 |= 2;
                  if (3 === u2) throw new Error("[sprintf] mixing positional and named placeholders is not (yet) supported");
                  r2.push(e2);
                }
                n2 = n2.substring(e2[0].length);
              }
              return s[t3] = r2;
            })(t2), arguments);
          }
          function l(t2, e2) {
            return u.apply(null, [t2].concat(e2 || []));
          }
          var s = /* @__PURE__ */ Object.create(null);
          e.sprintf = u, e.vsprintf = l, "undefined" != typeof window && (window.sprintf = u, window.vsprintf = l, void 0 === (r = function() {
            return { sprintf: u, vsprintf: l };
          }.call(e, n, e, t)) || (t.exports = r));
        })();
      }, function(t, e, n) {
        "use strict";
        const { lua_pop: r } = n(2), { luaL_requiref: a } = n(7), { to_luastring: u } = n(5), l = {};
        t.exports.luaL_openlibs = function(t2) {
          for (let e2 in l) a(t2, u(e2), l[e2], 1), r(t2, 1);
        };
        const s = n(17), { luaopen_base: o } = n(24), { luaopen_coroutine: i } = n(25), { luaopen_debug: c } = n(31), { luaopen_math: _ } = n(30), { luaopen_package: f } = n(32), { luaopen_os: p } = n(27), { luaopen_string: L } = n(28), { luaopen_table: h } = n(26), { luaopen_utf8: d } = n(29);
        l._G = o, l[s.LUA_LOADLIBNAME] = f, l[s.LUA_COLIBNAME] = i, l[s.LUA_TABLIBNAME] = h, l[s.LUA_OSLIBNAME] = p, l[s.LUA_STRLIBNAME] = L, l[s.LUA_MATHLIBNAME] = _, l[s.LUA_UTF8LIBNAME] = d, l[s.LUA_DBLIBNAME] = c;
        const { luaopen_fengari: A } = n(33);
        l[s.LUA_FENGARILIBNAME] = A;
      }]);
    }
  });

  // web/runtime-entry.js
  var fengari = __toESM(require_fengari_web_bundle());
  var { lua, lauxlib, lualib, to_luastring, to_jsstring } = fengari;
  var normalize = (p) => String(p).replaceAll("\\", "/").replace(/\/+/g, "/").replace(/^\.\//, "").replace(/\/+$/, "");
  // TH2L: FreakEngine scripts use the literal mod path assets/modpack/...; the port keeps the mod at mods/mod/.
  var normalizeTh2l = normalize;
  normalize = (p) => normalizeTh2l(p).replace(/^assets\/modpack(\/|$)/i, "mods/mod$1");
  var fs = {
    files: /* @__PURE__ */ Object.create(null),
    directories: /* @__PURE__ */ new Set([""]),
    texts: /* @__PURE__ */ Object.create(null),
    // TH2L: lookups ignore case (lime lowercased the names of the files recovered from FreakEngine.exe, and the
    // mod mixes cases, e.g. camBlur/camblur). A lowercase index keeps misses cheap.
    lowerIndex: null,
    lowerKey(p) {
      if (!this.lowerIndex) {
        this.lowerIndex = new Map();
        for (const k of Object.keys(this.files)) if (!this.lowerIndex.has(k.toLowerCase())) this.lowerIndex.set(k.toLowerCase(), k);
        for (const k of this.directories) if (!this.lowerIndex.has(k.toLowerCase())) this.lowerIndex.set(k.toLowerCase(), k);
      }
      return this.lowerIndex.get(p.toLowerCase());
    },
    canonical(p) {
      const trailing = /[\\/]$/.test(String(p));
      p = normalize(p);
      if (!Object.hasOwn(this.files, p) && !this.directories.has(p)) p = this.lowerKey(p) || p;
      return trailing && p ? p + "/" : p;
    },
    exists(p) {
      p = this.canonical(p).replace(/\/$/, "");
      return Object.hasOwn(this.files, p) || this.directories.has(p);
    },
    isDirectory(p) {
      return this.directories.has(this.canonical(p).replace(/\/$/, ""));
    },
    readDirectory(p) {
      p = this.canonical(p).replace(/\/$/, "");
      if (!this.isDirectory(p)) throw new Error(`Missing directory: ${p}`);
      const prefix = p ? p + "/" : "";
      return [...new Set([...Object.keys(this.files), ...this.directories].filter((k) => k.startsWith(prefix) && k !== p).map((k) => k.slice(prefix.length).split("/")[0]))];
    },
    read(p) {
      p = this.canonical(p);
      if (Object.hasOwn(this.texts, p)) return this.texts[p];
      throw new Error(`Text file unavailable: ${p}`);
    },
    mkdir(p) {
      this.lowerIndex = null;
      this.directories.add(normalize(p));
    },
    write(p, value) {
      this.lowerIndex = null;
      p = normalize(p);
      this.files[p] = true;
      this.texts[p] = String(value);
      try {
        localStorage.setItem("bfdi26:file:" + p, String(value));
      } catch (e) {
        console.warn("Save storage unavailable", e);
      }
    },
    remove(p) {
      this.lowerIndex = null;
      p = normalize(p);
      delete this.files[p];
      delete this.texts[p];
      try {
        localStorage.removeItem("bfdi26:file:" + p);
      } catch {
      }
    },
    async init(url = "files.json") {
      const response = await fetch(url);
      if (!response.ok) throw new Error(`File index: HTTP ${response.status}`);
      const data = await response.json();
      this.files = data.files;
      this.texts = data.texts;
      for (const file of Object.keys(this.files)) {
        const parts = file.split("/");
        parts.pop();
        while (parts.length) {
          this.directories.add(parts.join("/"));
          parts.pop();
        }
      }
      try {
        for (const key of Object.keys(localStorage)) if (key.startsWith("bfdi26:file:")) {
          const path = key.slice(12);
          this.files[path] = true;
          this.texts[path] = localStorage.getItem(key);
        }
      } catch {
      }
    }
  };
  function fromLua(L, index, seen = /* @__PURE__ */ new Map()) {
    const type = lua.lua_type(L, index);
    if (type === lua.LUA_TNIL) return null;
    if (type === lua.LUA_TBOOLEAN) return lua.lua_toboolean(L, index);
    if (type === lua.LUA_TNUMBER) return lua.lua_tonumber(L, index);
    if (type === lua.LUA_TSTRING) return to_jsstring(lua.lua_tostring(L, index));
    if (type !== lua.LUA_TTABLE) return null;
    const absolute = lua.lua_absindex(L, index), identity = lua.lua_topointer(L, index);
    if (seen.has(identity)) return seen.get(identity);
    const entries = [], placeholder = {};
    seen.set(identity, placeholder);
    lua.lua_pushnil(L);
    while (lua.lua_next(L, absolute)) {
      entries.push([fromLua(L, -2, seen), fromLua(L, -1, seen)]);
      lua.lua_pop(L, 1);
    }
    const array = entries.every(([k]) => Number.isInteger(k) && k >= 1) && entries.length === entries.reduce((max, [k]) => Math.max(max, k), 0);
    if (array) {
      const result = [];
      seen.set(identity, result);
      for (const [k, v] of entries) result[k - 1] = v;
      return result;
    }
    for (const [k, v] of entries) Object.defineProperty(placeholder, String(k), { value: v, enumerable: true, writable: true, configurable: true });
    return placeholder;
  }
  function toLua(L, value, seen = /* @__PURE__ */ new Set()) {
    if (value == null) return lua.lua_pushnil(L);
    switch (typeof value) {
      case "boolean":
        return lua.lua_pushboolean(L, value);
      case "number":
        return Number.isInteger(value) && value >= -2147483648 && value <= 2147483647 ? lua.lua_pushinteger(L, value) : lua.lua_pushnumber(L, value);
      case "string":
        return lua.lua_pushstring(L, to_luastring(value));
      case "object": {
        // Engine objects (sprites, cameras, tweens) can't become Lua tables; desktop Psych returns nil for them.
        const proto = Object.getPrototypeOf(value);
        if (!Array.isArray(value) && proto !== Object.prototype && proto !== null) return lua.lua_pushnil(L);
        if (seen.has(value)) return lua.lua_pushnil(L);
        seen.add(value);
        lua.lua_newtable(L);
        for (const [key, v] of Object.entries(value)) {
          if (Array.isArray(value)) lua.lua_pushinteger(L, Number(key) + 1);
          else lua.lua_pushstring(L, to_luastring(key));
          toLua(L, v, seen);
          lua.lua_rawset(L, -3);
        }
        seen.delete(value);
        return;
      }
      default:
        return lua.lua_pushnil(L);
    }
  }
  function dofile(L, path) {
    const status = lauxlib.luaL_loadbuffer(L, to_luastring(fs.read(path)), null, to_luastring("@" + path));
    return status || lua.lua_pcall(L, 0, lua.LUA_MULTRET, 0);
  }
  var compat = `
-- LuaJIT/5.1 accepts fractional numbers for integer format specifiers.
local format53 = string.format
function string.format(fmt, ...)
  local args = table.pack(...)
  local index = 0
  for conversion in fmt:gmatch('%%([-+ #0]*%d*%.?%d*[cdiouxXeEfgGqs%%])') do
    if conversion ~= '%' then
      index = index + 1
      local spec = conversion:sub(-1)
      if spec:match('[cdiouxX]') and type(args[index]) == 'number' then
        local n = args[index]
        args[index] = n < 0 and math.ceil(n) or math.floor(n)
      end
    end
  end
  return format53(fmt, table.unpack(args, 1, args.n))
end
math.pow = math.pow or function(x,y) return x^y end
unpack = table.unpack; loadstring = load; math.mod = math.fmod; table.maxn = function(t) local n=0 for k in pairs(t) do if type(k)=='number' and k>n then n=k end end return n end
function getfenv(f)
  if f == nil then f = 1 end
  if f == 0 then return _G end
  if type(f) == 'number' then f = debug.getinfo(f+1, 'f').func end
  for i=1,math.huge do local n,v=debug.getupvalue(f,i) if not n then break end if n=='_ENV' then return v end end
  return _G
end
function setfenv(f,env)
  if type(f)=='number' then f=debug.getinfo(f+1,'f').func end
  for i=1,math.huge do local n=debug.getupvalue(f,i) if not n then break end if n=='_ENV' then debug.upvaluejoin(f,i,function() return env end,1) break end end
  return f
end
package.path = 'mods/?.lua;mods/?/init.lua;assets/shared/?.lua;assets/shared/?/init.lua'
bit = {band=function(a,b,...) local r=a&b if select('#',...)>0 then return bit.band(r,...) end return r end,
bor=function(a,b,...) local r=a|b if select('#',...)>0 then return bit.bor(r,...) end return r end,
bxor=function(a,b,...) local r=a~b if select('#',...)>0 then return bit.bxor(r,...) end return r end,
bnot=function(a) return ~a end,lshift=function(a,b) return a<<b end,rshift=function(a,b) return (a&0xffffffff)>>b end,
arshift=function(a,b) return a>>b end,tobit=function(a) return a|0 end}
package.loaded.bit = bit
`;
  var api = {
    fs,
    lua,
    lauxlib,
    str: to_luastring,
    toLua,
    fromLua,
    dofile,
    callback: null,
    string(L, index) {
      const value = lua.lua_tostring(L, index);
      return value == null ? null : to_jsstring(value);
    },
    newstate() {
      return lauxlib.luaL_newstate();
    },
    register(L, name) {
      lua.lua_pushcfunction(L, (state) => api.callback(state, name));
      lua.lua_setglobal(L, to_luastring(name));
    },
    openlibs(L) {
      lualib.luaL_openlibs(L);
      for (const [name, fn] of Object.entries({
        dofile: (state) => {
          const path = api.string(state, 1);
          lua.lua_settop(state, 0);
          const status2 = dofile(state, path);
          if (status2) return lua.lua_error(state);
          return lua.lua_gettop(state);
        },
        loadfile: (state) => {
          const path = api.string(state, 1);
          const status2 = lauxlib.luaL_loadbuffer(state, to_luastring(fs.read(path)), null, to_luastring("@" + path));
          if (status2) {
            lua.lua_pushnil(state);
            lua.lua_insert(state, -2);
            return 2;
          }
          return 1;
        }
      })) {
        lua.lua_pushcfunction(L, fn);
        lua.lua_setglobal(L, to_luastring(name));
      }
      lua.lua_getglobal(L, to_luastring("package"));
      lua.lua_getfield(L, -1, to_luastring("searchers"));
      lua.lua_pushcfunction(L, (state) => {
        const name = api.string(state, 1).replaceAll(".", "/");
        for (const prefix of ["mods/", "assets/shared/"]) for (const suffix of [".lua", "/init.lua"]) {
          const path = prefix + name + suffix;
          if (fs.exists(path)) {
            const result = lauxlib.luaL_loadbuffer(state, to_luastring(fs.read(path)), null, to_luastring("@" + path));
            if (result) return lua.lua_error(state);
            lua.lua_pushstring(state, to_luastring(path));
            return 2;
          }
        }
        lua.lua_pushstring(state, to_luastring("\n	no packaged Lua module: " + name));
        return 1;
      });
      lua.lua_rawseti(L, -2, 2);
      lua.lua_pop(L, 2);
      const status = lauxlib.luaL_dostring(L, to_luastring(compat));
      if (status) throw new Error(api.string(L, -1));
    }
  };
  api.traceOn = /[?&]trace(=|&|$)/.test(location.search);
  api.trace = [];
  const traceFmt = (v) => {
    if (v === null || v === undefined) return 'nil';
    if (typeof v === 'number') return String(Math.round(v * 1000) / 1000);
    if (typeof v === 'string') return JSON.stringify(v.length > 60 ? v.slice(0, 60) + '~' : v);
    if (typeof v === 'boolean') return String(v);
    try { const s = JSON.stringify(v, (k, x) => typeof x === 'number' ? Math.round(x * 1000) / 1000 : x); return s && s.length > 120 ? s.slice(0, 120) + '~' : s; } catch (e) { return '<' + typeof v + '>'; }
  };
  api.traceCall = (script, func, name, args, ret) => {
    if (api.trace.length >= 600000) return;
    api.trace.push(String(script).replace(/^.*mods\/mod\//, '') + '|' + func + '|' + name + '(' + args.map(traceFmt).join(',') + ')=' + traceFmt(ret));
  };
  api.coerceArgs = (fn, args) => {
    const types = fn.__luaArgTypes || [];
    for (let i = 0; i < args.length; i++) {
      if (args[i] == null) continue;
      if (types[i] === "number" || types[i] === "integer") {
        const n = Number(args[i]);
        if (!Number.isFinite(n) || typeof args[i] === "string" && !args[i].trim())
          throw new Error(`Expected a number for ${fn.__luaName || "callback"} argument ${i + 1}, got ${String(args[i])}`);
        args[i] = types[i] === "integer" ? Math.trunc(n) : n;
      } else if (types[i] === "string") args[i] = String(args[i]);
    }
  };
  var reportedErrors = /* @__PURE__ */ new Set();
  api.reportError = (text) => {
    if (reportedErrors.has(text)) return;
    reportedErrors.add(text);
    console.error(text);
  };
  api.shaderSource = (source) => {
    source = source.replace(/(?<![\w.])((?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?)[fF]\b/g, "$1");
    const initializers = [];
    const result = source.replace(/^([ \t]*(?:highp\s+|mediump\s+|lowp\s+)?)(vec[234]|float|int|bool)\s+(\w+)\s*=\s*([^;]+);/gm, (whole, indent, type, name, value, offset) => {
      const prefix = source.slice(0, offset).replace(/\/\*[\s\S]*?\*\//g, "").replace(/\/\/[^\n]*/g, "");
      const depth = [...prefix].reduce((n, c) => n + (c === "{" ? 1 : c === "}" ? -1 : 0), 0);
      if (depth !== 0) return whole;
      initializers.push(name + " = " + value + ";");
      return indent + type + " " + name + ";";
    });
    return result.replace(/void\s+(?:main|mainImage)\s*\([^)]*\)\s*\{/, (match) => match + "\n" + initializers.join("\n"));
  };
  api.glsl300 = (source, vertex, highPrecision = false) => {
    if (highPrecision) source = source.replace(/\bprecision\s+(?:lowp|mediump)\s+float\s*;/g, "precision highp float;");
    source = source.replace(/^\s*#version[^\n]*\n/gm, "").replace(/^\s*#define\s+texture\s+flixel_texture2D\s*$/gm, "");
    source = source.replace(/\btexture\s*\(/g, "flixel_texture2D(").replace(/\btexture2D\s*\(/g, "texture(");
    source = source.replace(/\bvarying\b/g, vertex ? "out" : "in").replace(/\battribute\b/g, "in");
    if (!vertex) source = source.replace(/\bgl_FragColor\b/g, "bfdiFragColor");
    return "#version 300 es\nprecision highp float;\nprecision highp int;\n" + (vertex ? "" : "out vec4 bfdiFragColor;\n") + source;
  };
  api.auditResult = (text) => {
    let result = document.getElementById("shader-audit");
    if (!result) {
      result = document.createElement("pre");
      result.id = "shader-audit";
      result.style.cssText = "position:fixed;right:0;top:0;max-height:90vh;z-index:30;overflow:auto;background:#101018e6;color:white;padding:30px;margin:0";
      document.body.appendChild(result);
    }
    result.textContent = text;
  };
  api.loading = (text) => {
    let overlay = document.getElementById("song-loading");
    if (text == null) {
      overlay?.remove();
      return;
    }
    if (!overlay) {
      overlay = document.createElement("div");
      overlay.id = "song-loading";
      overlay.style.cssText = 'position:fixed;inset:0;z-index:20;display:flex;align-items:flex-end;justify-content:center;background:#101018 url("loading-background.jpg") center/contain no-repeat;color:white;font:20px sans-serif;text-align:center;padding:0';
      const progress = document.createElement("div");
      progress.style.cssText = "box-sizing:border-box;width:100%;padding:20px 24px max(20px,env(safe-area-inset-bottom));background:#101018e6;text-shadow:0 1px 3px black";
      overlay.appendChild(progress);
      document.body.appendChild(overlay);
    }
    overlay.firstElementChild.textContent = text;
  };
  api.plan = (song) => {
    const slug = String(song.song).toLowerCase().replaceAll(" ", "-");
    const folder = Object.keys(fs.files).find((p) => p.toLowerCase() === `mods/songs/${slug}/${slug}.json`)?.split("/")[2] || slug;
    const refs = /* @__PURE__ */ new Set([song.player1, song.player2]);
    const stageText = fs.texts[`mods/stages/${song.stage}.json`] || fs.texts[`assets/shared/stages/${song.stage}.json`];
    const stageData = stageText ? JSON.parse(stageText) : {};
    if (!stageData.hide_girlfriend) refs.add(song.gfVersion || "gf");
    for (const event of song.events || []) for (const [name, target, character] of event[1] || []) {
      if (name === "Change Character" && character) refs.add(character);
    }
    const scriptTexts = [];
    for (const [p, t] of Object.entries(fs.texts)) {
      const stage = p.toLowerCase().startsWith(`mods/stages/${String(song.stage).toLowerCase()}.`);
      if (stage || p.startsWith(`mods/songs/${folder}/`) || p.startsWith("mods/scripts/") || p.startsWith("mods/custom_events/")) scriptTexts.push(t);
    }
    scriptTexts.push(JSON.stringify(song));
    const values = /* @__PURE__ */ new Set();
    for (const text of scriptTexts) for (const match of text.matchAll(/(['"])((?:\\.|(?!\1)[^\\\r\n])*)\1/g)) values.add(match[2]);
    for (const text of scriptTexts) {
      for (const match of text.matchAll(/Change Character['"]\s*,\s*['"][^'"]+['"]\s*,\s*['"]([^'"]+)['"]/g)) refs.add(match[1]);
      for (const match of text.matchAll(/addCharacterToList\(\s*['"]([^'"]+)['"]/g)) refs.add(match[1]);
    }
    for (const value of values) {
      if (fs.texts[`mods/characters/${value}.json`] || fs.texts[`assets/shared/characters/${value}.json`]) refs.add(value);
    }
    for (const ref of refs) for (const prefix of ["mods/characters/", "assets/shared/characters/"]) {
      const key = prefix + ref + ".json";
      if (fs.texts[key]) {
        const character = JSON.parse(fs.texts[key]);
        if (character.image) values.add(character.image);
      }
    }
    const imageRefs = [...values].filter((v) => v && !v.startsWith("http") && v !== "characters/" && v !== "backgrounds/" && v !== "images/").map((v) => normalize(v).replace(/^mods\/images\//, "").replace(/^images\//, "").replace(/\.(png|jpg|jpeg)$/, "").toLowerCase());
    const plan = [];
    for (const path of Object.keys(fs.files)) {
      const key = path.toLowerCase();
      if (key.endsWith(".ogg") && key.startsWith(`mods/songs/${folder.toLowerCase()}/`)) {
        plan.push(path);
        continue;
      }
      if (key.endsWith(".ogg") && /^(?:mods|assets\/shared)\/sounds\//.test(key)) {
        plan.push(path);
        continue;
      }
      if (/^assets\/shared\/images\/[^/]+\.(png|jpg|jpeg)$/.test(key)) {
        plan.push(path);
        continue;
      }
      if (!/\.(png|jpg|jpeg)$/.test(key)) continue;
      const image = key.replace(/^(mods|assets\/shared)\/images\//, "").replace(/\.(png|jpg|jpeg)$/, "");
      if (/^(?:hud|icons|pixelui|notesplashes|note_assets|noteskins)(?:\/|$|_)/.test(image)) {
        plan.push(path);
        continue;
      }
      if (image.startsWith("menus/") || image.startsWith("soundtrays/")) continue;
      if (imageRefs.some((ref) => image === ref || image.startsWith(ref + "/") || ref.includes("/") && image.startsWith(ref))) plan.push(path);
    }
    return plan;
  };
  // TH2L: menus and fights are Lua "songs" whose scripts build paths from strings ('game_interface/main/' .. name,
  // 'assets/modpack/souls/' .. fighter). Follow the stage script and every script it can load, then preload only the
  // images those scripts name (a string ending in "/" takes that whole folder). Sounds and music stream on demand
  // (lime's html5 audio), except the song's own audio.
  const basePlan = api.plan;
  api.plan = (song) => {
    if (!fs.files["mods/mod/scripts/thwl/thwl.lua"]) return basePlan(song);
    const M = "mods/mod/";
    const lowerFiles = new Map(Object.keys(fs.files).map((k) => [k.toLowerCase(), k]));
    const slug = String(song.song).toLowerCase().replaceAll(" ", "-");
    const queue = [], seen = new Set();
    const addText = (key) => { const k = lowerFiles.get(key.toLowerCase()); if (k && fs.texts[k] != null && !seen.has(k)) { seen.add(k); queue.push(k); } };
    addText(M + "stages/" + song.stage + ".lua");
    for (const k of Object.keys(fs.texts)) {
      const l = k.toLowerCase();
      if (/^mods\/mod\/scripts\/[^/]+\.lua$/.test(l)) addText(k);
    }
    for (const event of song.events || []) for (const [name] of event[1] || []) addText(M + "custom_events/" + name + ".lua");
    const values = new Set([song.player1, song.player2, song.gfVersion || "gf"]), concat = new Set();
    for (let i = 0; i < queue.length; i++) {
      for (const m of fs.texts[queue[i]].matchAll(/(['"])((?:\\.|(?!\1)[^\\\r\n])*)\1/g)) {
        const raw = m[2];
        // 'game_interface/main/s' .. name: a partial file name, completed at run time.
        if (raw && raw.includes("/") && /^\s*\.\./.test(fs.texts[queue[i]].slice(m.index + m[0].length, m.index + m[0].length + 8))) concat.add(raw);
        if (!raw || values.has(raw)) continue;
        values.add(raw);
        const v = normalize(raw).toLowerCase();
        const rel = v.startsWith(M) ? v.slice(M.length) : v;
        addText(M + rel + (rel.endsWith(".lua") ? "" : ".lua"));
        if (raw.endsWith("/")) for (const [l, k] of lowerFiles) if (l.startsWith(M + rel + "/") && l.endsWith(".lua") && !l.slice(M.length + rel.length + 1).includes("/")) addText(k);
      }
    }
    // Song folder scripts (data/<song>/*.lua)
    for (const [l, k] of lowerFiles) if (l.startsWith(M + "data/" + slug + "/") && l.endsWith(".lua")) addText(k);
    const exact = new Set(), prefixes = [];
    for (const raw of values) {
      if (!raw || raw.startsWith("http")) continue;
      let v = normalize(raw).toLowerCase().replace(/^mods\/mod\//, "").replace(/^images\//, "").replace(/\.(png|jpg|jpeg)$/, "");
      if (!v) continue;
      exact.add(v);
      if (raw.endsWith("/") && v.includes("/")) prefixes.push(v + "/");
      else if (concat.has(raw) && v.includes("/")) prefixes.push(v);
    }
    for (const ref of [song.player1, song.player2, song.gfVersion || "gf"]) for (const pre of [M + "characters/", "assets/shared/characters/"]) {
      const t = fs.texts[pre + ref + ".json"]; if (t) try { const c = JSON.parse(t); if (c.image) exact.add(String(c.image).toLowerCase()); } catch {}
    }
    const plan = [];
    for (const [key, path] of lowerFiles) {
      if (/\.(ogg|wav)$/.test(key)) { if (key.startsWith(M + "songs/" + slug + "/") && !key.slice((M + "songs/" + slug + "/").length).includes("/")) plan.push(path); continue; }
      if (!/\.(png|jpg|jpeg)$/.test(key)) continue;
      if (/^assets\/shared\/images\/[^/]+\.(png|jpg|jpeg)$/.test(key)) { plan.push(path); continue; }
      if (/^mods\/mod\/images\/[^/]+\.(png|jpg|jpeg)$/.test(key)) { plan.push(path); continue; } // root images: countdown, ratings, UI (1.4 MB)
      const image = key.replace(/^(mods\/mod|mods|assets\/shared)\/images\//, "").replace(/\.(png|jpg|jpeg)$/, "");
      if (/^(?:hud|icons|pixelui|notesplashes|note_assets|noteskins)(?:\/|$|_)/.test(image)) { plan.push(path); continue; }
      if (exact.has(image) || prefixes.some((p) => image.startsWith(p) && !image.slice(p.length).includes("/"))) plan.push(path);
    }
    return plan;
  };
  // TH2L menus share one preload: the first menu loads every menu's assets, so moving between menus (main menu,
  // shop, wishes, options, credits) never waits or pops images in. Fights still load (and free) their own assets.
  const th2lSongPlan = api.plan;
  const TH2L_MENU_STAGES = ["0flash", "0main", "0options", "2gacha", "3shop", "9credits"];
  const TH2L_MENU_SONGS = ["begin", "main-menu", "options", "gacha", "shop", "credits"];
  let th2lMenuBundle = null;
  api.plan = (song) => {
    if (!fs.files["mods/mod/scripts/thwl/thwl.lua"]) return th2lSongPlan(song);
    if (!TH2L_MENU_STAGES.includes(String(song.stage))) {
      // Fights: the fighter, singer, enemy, pet and UI images are chosen from save data at run time
      // ('fighters/' .. getSave('fighter')), so preload those folders whole (about 15 MB). An image that is not
      // preloaded is created blank and never fills in.
      const all = new Set(th2lSongPlan(song));
      const folders = ["fighters", "singer", "enemy", "death", "particles", "pets", "fades", "textures", "noteskins", "notesplashes",
        "game_interface/ui", "game_interface/pause", "game_interface/results", "game_interface/damage", "game_interface/arena",
        "game_interface/practice", "game_interface/mobile", "game_interface/mouse", "game_interface/xbox"].map((f) => "mods/mod/images/" + f + "/");
      for (const path of Object.keys(fs.files)) {
        const low = path.toLowerCase();
        if (/\.(png|jpg|jpeg)$/.test(low) && folders.some((folder) => low.startsWith(folder))) all.add(path);
      }
      return [...all];
    }
    if (!th2lMenuBundle) {
      const all = new Set();
      for (const name of TH2L_MENU_SONGS) {
        const text = fs.texts[`mods/mod/data/${name}/${name}.json`];
        if (!text) continue;
        let chart = JSON.parse(text);
        if (chart.song && typeof chart.song === "object") chart = chart.song;
        for (const path of th2lSongPlan(chart)) all.add(path);
      }
      for (const path of th2lSongPlan(song)) all.add(path);
      // Menu helpers like makeSprite('s_key1', 'icon/' .. key) prepend their own folder, so the script strings
      // don't give full paths: take the menus' image folders whole.
      const menuFolders = ["main", "shop", "gacha", "options", "credits", "flash", "ui", "mobile", "mouse", "xbox"]
        .map((name) => "mods/mod/images/game_interface/" + name + "/");
      for (const path of Object.keys(fs.files)) {
        const low = path.toLowerCase();
        if (/\.(png|jpg|jpeg)$/.test(low) && menuFolders.some((folder) => low.startsWith(folder))) all.add(path);
      }
      th2lMenuBundle = [...all];
    }
    return th2lMenuBundle;
  };
  api.th2lPlan = api.plan;
  globalThis.BFDIWeb = api;
})();
/*! Bundled license information:

fengari-web/dist/fengari-web.bundle.js:
  (**
  @license MIT
  
  Copyright © 2017-2018 Benoit Giannangeli
  Copyright © 2017-2018 Daurnimator
  Copyright © 1994–2017 Lua.org, PUC-Rio.
  *)
*/
