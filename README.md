<div align="center">

<h1>ne16</h1>

<a href="https://github.com/OpenXiRang/xrspec"><img alt="spec" src="https://img.shields.io/badge/spec-v2.0.0-2E3440?style=flat-square"></a>
<img alt="lang" src="https://img.shields.io/badge/lang-SV-4C6A92?style=flat-square">
<a href="LICENSE-MIT"><img alt="MIT" src="https://img.shields.io/badge/MIT-5E81AC?style=flat-square"></a>
<a href="LICENSE-APACHE"><img alt="Apache-2.0" src="https://img.shields.io/badge/Apache--2.0-6D8CB5?style=flat-square"></a>
<a href="LICENSE-MULAN"><img alt="MulanPSL-2.0" src="https://img.shields.io/badge/MulanPSL--2.0-8FC6D6?style=flat-square"></a>

<sub>PULP's 16-channel neural engine, taken as a black box.</sub>

</div>

<hr>

<h3>Configuration</h3>

<div align="center">
<table>
<tr><th align="center" valign="middle"><small>Knob</small></th><th align="center" valign="middle"><small>Default</small></th><th align="center" valign="middle"><small>Type / Domain</small></th><th align="center" valign="middle"><small>Description</small></th></tr>
<tr><td align="center" valign="middle"><small><code>bw</code></small></td><td align="center" valign="middle"><small><code>288</code></small></td><td align="center" valign="middle"><small><code>[288, 576]</code></small></td><td align="center" valign="middle"><small>Parameter bw</small></td></tr>
<tr><td align="center" valign="middle"><small><code>cnt</code></small></td><td align="center" valign="middle"><small><code>16</code></small></td><td align="center" valign="middle"><small><code>[8, 16, 32]</code></small></td><td align="center" valign="middle"><small>Parameter cnt</small></td></tr>
<tr><td align="center" valign="middle"><small><code>id</code></small></td><td align="center" valign="middle"><small><code>16</code></small></td><td align="center" valign="middle"><small><code>[8, 16, 32]</code></small></td><td align="center" valign="middle"><small>Parameter id</small></td></tr>
<tr><td align="center" valign="middle"><small><code>mp</code></small></td><td align="center" valign="middle"><small><code>9</code></small></td><td align="center" valign="middle"><small><code>[4, 9]</code></small></td><td align="center" valign="middle"><small>Parameter mp</small></td></tr>
<tr><td align="center" valign="middle"><small><code>nContext</code></small></td><td align="center" valign="middle"><small><code>1</code></small></td><td align="center" valign="middle"><small><code>[1, 2, 4]</code></small></td><td align="center" valign="middle"><small>Parameter nContext</small></td></tr>
<tr><td align="center" valign="middle"><small><code>nCores</code></small></td><td align="center" valign="middle"><small><code>9</code></small></td><td align="center" valign="middle"><small><code>[4, 8, 9, 16]</code></small></td><td align="center" valign="middle"><small>Parameter nCores</small></td></tr>
<tr><td align="center" valign="middle"><small><code>tpIn</code></small></td><td align="center" valign="middle"><small><code>16</code></small></td><td align="center" valign="middle"><small><code>[8, 16, 32]</code></small></td><td align="center" valign="middle"><small>Parameter tpIn</small></td></tr>
<tr><td align="center" valign="middle"><small><code>tpOut</code></small></td><td align="center" valign="middle"><small><code>32</code></small></td><td align="center" valign="middle"><small><code>[16, 32, 64]</code></small></td><td align="center" valign="middle"><small>Parameter tpOut</small></td></tr>
</table>
</div>

<hr>

<h3>Usage</h3>

```console
$ ran lint ne16
$ ran test ne16
$ ran export ne16 -f rdl
```

<hr>

<h3>License</h3>

Licensed under [MIT](LICENSE-MIT), [Apache-2.0](LICENSE-APACHE), or [MulanPSL-2.0](LICENSE-MULAN).
