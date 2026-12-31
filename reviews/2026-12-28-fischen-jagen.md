# Zwei Seiten: Fischen und Jagen (28. Dezember 2026)

## Was sich geändert hat

Die Seite „Jagen und Fischen in den Bundesländern“ ist in [Fischen](../site/fischen.md) und [Jagen](../site/jagen.md) geteilt, beide unter
Alltag → Natur, mit Verweis aufeinander. Die alte Seite ist gelöscht, ohne Weiterleitung. Alle Tabellenzeilen, Hinweise, Links und
Fragen der alten Seite stehen auf einer der beiden neuen; aufgeteilt wurden nur Überschriften, Einleitung, die Zeilen zu den Schonzeiten
(Fische, Wild) und die Liste der Verordnungen. Der Hinweis zu Schutzgebieten und der Satz zu den Verordnungen über Schonzeiten stehen
auf beiden. Die Prüfung der Seite ist in zwei Tests geteilt (`verify/test_uebersicht_fischen.py`, `verify/test_uebersicht_jagen.py`,
gemeinsame Funktionen in `verify/uebersicht_jagdfischerei.py`).

## Neu auf „Fischen“

| Thema | Länder | Beleg |
|---|---|---|
| Behinderung, Fischen ohne eigene Karte bzw. ohne Ausweis (Tabelle) | Kärnten, Salzburg, Tirol, Vorarlberg, Wien | §§ 25 K-FG, 15 Sbg, 28 Tirol, 12 Vbg (Abs 2, 3), 27a Wien |
| Höchststrafen (Tabelle) | alle außer Burgenland; Steiermark nur Fischen ohne Berechtigung | §§ 63 K-FG, 36 NÖ, 48 OÖ, 51 Sbg, 26 Stmk, 62 Tirol, 30 Vbg, 64 Wien |
| Betreten fremder Grundstücke (Punkte) | Vorarlberg, Wien | § 23 Vbg, § 39 Wien |
| Jugend-Fischerausweis (Satz) | Vorarlberg | § 14 Abs 1 Satz 3 Vbg |

Die vier Vorarlberger Punkte aus den Vorschlägen Nummer 2 bis 5 der [Prüfung von PR #1510](2026-12-28-pr-1510-review.md) sind damit auf der
Seite, am Wortlaut der §§ 12, 14, 23 und 30 verglichen. Die Zeilen der anderen Länder stützen sich auf vorhandene Modelle; es wurde
nichts neu formalisiert. Die neuen Aussagen stehen in `JagdFischerei/Uebersicht.lean` (`behinderung_*`, `betreten_*`,
`jugendausweis_vorarlberg`, `fischStrafe_werte`).

## Lücken beim Fischen

Kein Modell vorhanden, daher auf der Seite nichts behauptet:

* Betreten fremder Grundstücke: Burgenland, Kärnten, Niederösterreich, Oberösterreich, Salzburg, Steiermark, Tirol.
* Fischen mit Behinderung: Burgenland, Niederösterreich, Oberösterreich, Steiermark.
* Strafen: Burgenland; Steiermark für nicht mitgeführte oder nicht vorgezeigte Papiere.
* Befristeter Jugend-Ausweis: außer Vorarlberg nirgends.
* Nicht auf die Seite genommen: die Befugnisse der Fischereiaufseher (Vorarlberg modelliert).

## Lücken beim Jagen (nur festgehalten, nichts gebaut)

* Keine Übersicht der Strafen. Eigene Strafmodule gibt es für die Steiermark, Tirol und Vorarlberg, sonst nur einzelne Strafen.
* Fremde Grundstücke (Wege der Jagdausübenden über fremden Grund) stehen nicht auf der Seite; vergleichbare Modelle gibt es nicht für
  alle Länder.
* Jagdkarte bei Behinderung und Jagd für Jugendliche über das Mindestalter hinaus sind nicht dargestellt.

## Nachgelesen am Normtext

Strafen (acht Länder), Behinderung (Kärnten, Salzburg, Tirol, Wien) und § 39 Wiener Fischereigesetz am Gesetzestext nachgelesen. Zwei Stellen berichtigt:

* **Salzburg:** Die Begleitperson braucht eine gültige Fischerkarte und die Erlaubnis des Bewirtschafters (§ 2 Z 6). Sie muss keine Erlaubnisse vergeben können. Den Nachweis der Behinderung muss man mitführen (§ 15 Abs 3 Z 2).
* **Verfall:** Die Tabelle nannte ihn nur bei Oberösterreich und Vorarlberg, es gibt ihn aber in allen neun Ländern, mit verschiedenen Voraussetzungen. Jetzt steht er als allgemeiner Hinweis über der Tabelle, mit der Steiermark als Beispiel (§ 26a).

## Gate

Volles Gate am 28. Dezember 2026 auf `368de85d2`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
