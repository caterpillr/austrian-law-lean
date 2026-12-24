# Review: Bienenzucht in sechs Ländern (24. 12. 2026)
Geprüft gegen die RIS-Texte (Fassung 24. 12. 2026); Module und `Fragen/Bienen.lean`. Kein Code geändert, kein Build. Zitate im Modulkopf stimmen wörtlich; die Rechtsprechungsangabe passt zu den Abfragedateien.
## Übergreifend
- G1 (Kl. 2) `heimMindestabstand` in allen sechs: `none` heißt zugleich ‚zulässig ohne Mindestzahl‘ (Vereinbarung, Hindernis, Höhe: „Ein geringerer Abstand … ist zulässig, wenn“), ‚§ gilt nicht‘ und ‚offen‘; abgewendet dagegen `some 0`. Fix: Ergebnistyp `mindestens n` / `jederGeringereZulässig` / `nichtGeregelt` / `offen`.
- G2 (Kl. 3) `bgld_heim_zehn`, `bgld_wander_600`, `stmk_heim_sieben`, `ooe_heim_zehn`: Docstring ‚9 m zu wenig‘ u. ä., der Beweis dazu ist reine Arithmetik (`9 < 10`, `600 ≤ 599`) ohne Modell. Fix: eine `…Eingehalten`-Funktion wie in Vbg.
## Vorarlberg
- V1 (Kl. 1) `VbgBZG`, Befunde: ‚Ab 30 Bienenstöcken … verdoppelt‘. § 3 Abs 3: „mehr als 30“ (ab 31). Der genannte Satz `vbg_wander_200` existiert nicht. Fix: ‚Mit mehr als 30‘, `vbg_wander_100_200`.
- V2 (Kl. 2) `wanderAbstandHeim`: altplatz → `0` (auch `…Am` → `some 0`). Abs 2 sagt nur „Der Abs. 1 gilt nicht“, nennt keine Zahl. Fix: `Option Nat`, `none` bzw. ‚Regel gilt nicht‘.
- V3 (Kl. 3) Befunde ‚schon vor dem Heimbienenstand gedient‘ ohne „innerhalb der letzten fünf Jahre“; `vbg_altplatz_ohne_regel` sagt ‚bestanden‘ statt „benützt“; Docstring-Satz ‚Gilt er nicht, wenn …‘ verunglückt.
- V4 (Kl. 3) `heimMindestabstand`/Überschrift: § 2 gilt für jeden Bienenstand (auch Wanderstände), § 10 Abs 2 nur für „Heimbienenstände“. Ein Wanderstand mit `bestandsschutz = true` bekäme fälschlich `none`. Fix: Docstring klarstellen.
## Burgenland
- B1 (Kl. 1) `frage_bgld_wander_550`: ‚Nein‘ bei 550 m. § 9 Abs 3 „Geringere Abstände können mit den benachbarten Ortsimkern vereinbart werden“, Abs 4 Zulassung durch den Bürgermeister; beide Annahmen fehlen. Fix: Annahmen nennen und als Eingaben führen.
- B2 (Kl. 2) `wanderAbstandHaus` ohne Eingaben zu § 9 Abs 3/4 (liefert 600 trotz Vereinbarung); `wanderSeitlich`/`wanderFront` sind Konstanten ohne § 13 Abs 1 Satz 2 (Einverständnis). Fix: Eingaben wie Stmk `einverstaendnis`.
- B3 (Kl. 2) § 3 Abs 4 und § 13 Abs 2: Flugfront „mindestens 10 m“ von Verkehrswegen, 40 m von Autobahnen, ohne Ausnahme; nicht modelliert, § 13 Abs 2 fehlt auch in ‚Nicht modelliert‘. Befund ‚abgewendet: kein Mindestabstand‘ (`some 0`) sagt dadurch zu viel. Fix: modellieren oder Befund auf ‚zur fremden Grenze‘ beschränken.
## Kärnten
- K1 (Kl. 1) `heimMindestabstand`: `.offen` → `none` auch ohne Hindernis/Höhe, wo nichts zu verringern ist; `ktn_heim_20_15_10` beweist das für sensibel und Straße. § 4 Abs 1: 20 bzw. 15 m stehen fest. Fix: Wertung nur auswerten, wenn eine Verringerung in Frage kommt.
- K2 (Kl. 1) `frage_ktn_schule_zwanzig`: ‚Nein‘ zu 15 m ohne Annahme. Nach Abs 2 lit a genügen mit 2,5-m-Hindernis ohne Belästigung 15 m; ‚das ist hier nicht die Frage‘ trägt nicht. Fix: Annahme ‚kein Hindernis‘.
- K3 (Kl. 2) Abs 3: kein Eingang für „sofern nicht die Bienenhalter … zustimmen“; `wanderZuWanderFront/Sonst` sind Konstanten, gelten auch unter 20 Stöcken (Satz hängt an „bei einer Anzahl von“); „Neuaufstellung“ fehlt.
- K4 (Kl. 2) § 19 Abs 2: Bestandsstände hatten sechs Monate Frist; `heimMindestabstandAm ⟨2008,1,1⟩` verlangt die Abstände sofort von jedem Stand. Fix: Eingabe `bestand`, bis 1. 7. 2008 `none`.
- K5 (Kl. 3) Abs 2 letzter Satz („auch dann“): dass die 3-m-Höhe ebenfalls Belästigungsfreiheit (`.ja`) braucht, ist eine nicht benannte Lesart. Fix: als Lesart nennen. 20 − 5 = 15 m (sensibel) hat zudem kein Beispiel.
- K6 (Kl. 3) Docstring `heimMindestabstand`: Abs 1 gilt nur „von den Flugöffnungen bis zur gegenüberliegenden Grenze“; die Funktion hat keine Seite, das muss dort stehen.
- K7 (Kl. 4) § 4 Abs 4 (Stockzahl per Verordnung) fehlt in ‚Nicht modelliert‘; das Zitat zu Abs 3 lässt gerade „500 m“ aus (RIS schreibt „von500 m“).
## Steiermark
- S1 (Kl. 1) `frage_stmk_scheidemittel_offen`: ‚Offen‘. Die Frage erfüllt alle Merkmale von § 4 Abs 2 lit a, also „Ein geringerer Abstand als 7 m ist zulässig“: Antwort Ja (vorbehaltlich ‚zweckentsprechend‘ und § 2). Fix: mit G1.
- S2 (Kl. 2) `wanderSeitlich`/`wanderFront`: Konstanten ohne § 16 Abs 1 Satz 2 (Einverständnis) und Abs 5 (§ 4 Abs 3 sinngemäß: Bürgermeister).
- S3 (Kl. 3) § 4 Abs 3 nennt „Abweichungen von den Entfernungsbestimmungen (Abs.2)“; dass ein Bescheid ohne Scheidemittel die 7 m aufhebt und ‚weniger‘ zulässt, ist eine unbenannte Lesart.
- S4 (Kl. 4) Befund ‚Einklang mit den Ortsimkern‘ statt „Einverständnis“; `wanderAbstandOrtAm` ohne Grenztagsbeispiel.
## Tirol
- T1 (Kl. 1) `heimMindestabstand`: bei `aussenorts` und `.offen` `none`, auch wenn `reduziert = true` (lit b/c erfüllt; § 3 Abs 2 verbindet mit „oder“): richtig 4 bzw. 0. Fix: `reduziert` zuerst prüfen.
- T2 (Kl. 1) Geltungsbeginn: ‚Diese Übergangsregel ist eine Eingabe des Aufrufers‘. Es gibt keine solche Eingabe; `standAbstand(Am)` liefert auch für befreite Stände (§ 14 Abs 2–4) eine Zahl. Fix: Eingabe ergänzen.
- T3 (Kl. 2) § 4 „es sei denn … geringere Abstände vereinbart“ fehlt als Eingabe; § 14 Abs 6 (rechtmäßige Stände ab 60 Stöcken: alte Fassung) ergibt im Modell bei 61 fälschlich 500 m.
- T4 (Kl. 3) `frage_tirol_45_stoecke`: ‚Nein‘ ohne die Annahmen ‚keine Vereinbarung, kein Bestandsstand nach § 14‘.
- T5 (Kl. 3) Befunde: ‚anders als in Vorarlberg nicht auf zwei Meter gesenkt‘ ist schief (auch Vbg hat 7 m auf der Flugseite); Satz zu Abs 3 verunglückt (Abs 3 schließt Unterschreiten nach Abs 1 und 2 aus). Begattungskästchen (§ 4 Satz 2) fehlen im Docstring zu `stoecke`; § 14 Abs 3/4 fehlen in der Zusammenfassung.
## Oberösterreich
- O1 (Kl. 1) Befunde: ‚auch mit einem Nachbarn ohne Blick auf die Flugöffnungen … Die Regel verlangt keine Richtung‘. § 3 Abs 1: „von den Flugöffnungen bis zu den der Flugfront gegenüberliegenden Nachbargrundgrenzen“. Fix: Satz streichen/umkehren.
- O2 (Kl. 1) Befunde: ‚Der Bürgermeister muss einen geringeren Abstand bewilligen‘. § 3 Abs 3: „kann der Bürgermeister … bewilligen“, nur auf Antrag und unter lit a und b.
- O3 (Kl. 1) `frage_ooe_vereinbarung_offen`: ‚Offen‘. § 3 Abs 2 lit a: mit Vereinbarung ist der geringere Abstand „zulässig“: Antwort Ja (Vereinbarung über 8 m).
- O4 (Kl. 2) Keine Eingabe für „Aufstellung (Neuaufstellung, Wiederaufstellung, Erweiterung)“ (§ 3 Abs 1, § 9); ein bloß bestehender Stand bekommt 10 bzw. 50 m.
- O5 (Kl. 3) Annahme (4) sagt, die Lesart stehe im Docstring, dort fehlt sie; `frage_ooe_wander_31` nennt ‚keine Vereinbarung‘ nicht; ‚Nicht modelliert‘ erfindet Bescheide nach § 8 Abs 3; das allgemeine Beeinträchtigungsverbot § 8 Abs 1 fehlt.
## Phase 1 gegen Modell
- Vbg: Zahlen und Grenzen gleich (2/7/5/7, 400, 30→100, 31→200); Abweichung nur `0` statt ‚gilt nicht‘ (V2) und § 2 auch für Wanderstände (V4).
- Bgld: 10, 600, 300/500 gleich; ich hatte 10/40 m an Straßen (B3), Ausnahmen § 9 Abs 3/4 (B2) und § 10 Abs 2 (15 m: Zustimmung, als nicht modelliert genannt, kein Fund).
- Ktn: 20/15/10, −5/−6/4, 20–50/>50, >15 gleich; Abweichungen `.offen` (K1), Zustimmung und Konstanten (K3), § 19 Abs 2 (K4).
- Stmk: 7, 50→500, 51→1000, 100/200 gleich; § 13 Abs 2 (25 m) und § 16 Abs 2 als nicht modelliert genannt (kein Fund); ‚zulässig‘ statt ‚offen‘ (S1).
- Tirol: 7/4, 4/0, sensibel 7, 21/41/61 gleich; Abweichungen T1–T3.
- OÖ: 10, 50, 3 m Untergrenze, 30→500, 31→1000 gleich; Abweichungen O1–O4.
