import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Bergführergesetz: Konzession (§ 4 Abs 1, 3, 4)

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer 20000436, Fassung vom 22. Dezember 2026 (Abruf). Dokumentnummer
des § 4: `LVB40039721` (Fassung LGBl.Nr. 15/2006, 1/2008, 59/2016, 5/2020), des § 48: `LVB40039739`.

## Geltungsbeginn

Die Antworten gelten für Prüfungstage ab dem 1. März 2020; davor nicht erfasst. § 4 Abs 4 (zehnjährige Sperre) steht erst in der
Fassung LGBl.Nr. 5/2020; dieses Gesetz tritt nach § 48 Abs 1 „an dem auf die Kundmachung folgenden Monatsersten“ in Kraft
(kundgemacht am 27. Februar 2020). Ein Widerruf von vor diesem Tag zählt nach dem Wortlaut mit (Lesart: § 48 trifft dazu keine
Übergangsregel).

## Wortlaut

* **§ 4 Abs 1 (Satz und lit a bis c):** „Die Konzession als Bergführer, als Canyoning-Führer bzw. als Sportkletterlehrer ist von der
  Landesregierung auf Antrag Personen zu erteilen, die a) die österreichische Staatsbürgerschaft besitzen oder nach dem Recht der
  Europäischen Union oder aufgrund eines Staatsvertrages gleichzustellen sind, b) das 18. Lebensjahr vollendet haben und c) verlässlich,
  für den Beruf körperlich und geistig geeignet sowie fachlich befähigt sind.“
* **§ 4 Abs 3:** „Als verlässlich nach Abs. 1 lit. c gilt eine Person nicht, wenn sie wegen einer vorsätzlichen, mit mehr als
  einjähriger Freiheitsstrafe bedrohten Handlung oder wegen einer strafbaren Handlung gegen die Sittlichkeit von einem ordentlichen
  Gericht verurteilt worden ist und diese Verurteilung weder getilgt worden ist noch der beschränkten Auskunft nach dem Tilgungsgesetz
  1972 oder vergleichbaren Vorschriften eines anderen Staates unterliegt.“
* **§ 4 Abs 4:** „Die Verlässlichkeit im Sinne von Abs. 1 lit. c liegt auch bei einer Person nicht vor, deren Konzession aufgrund § 18
  Abs. 2 lit. b oder c widerrufen worden ist und seit dem Widerruf zehn Jahre noch nicht verstrichen sind.“
* **§ 4 Abs 2 (Paraphrase, nicht Wortlaut):** Die fachliche Befähigung ist durch die Prüfungen nach §§ 5 bis 7 oder die Anerkennung nach
  §§ 10 und 11 nachzuweisen. Ob die Prüfung bestanden wurde, ist eine Tatsache der Eingabe (`Antrag.fachlichBefaehigt`).

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Im RIS (Seiten der Suche, gelesen am 22. 12. 2026) gibt es zum Vorarlberger Bergführergesetz Entscheidungen, aber keine
der gelesenen betrifft § 4 (Voraussetzungen der Konzession):

* LVwG Vorarlberg 27. 1. 2025, LVwG-1-1062/2024-R22 (ECLI:AT:LVWGVO:2025:LVwG.1.1062.2024.R22): zur Strafbestimmung des § 46
  Abs 1 lit a (siehe `VbgBergfG.Befugnis`).
* VwGH 20. 12. 2024, Ra 2024/08/0138 (ECLI:AT:VWGH:2024:RA2024080138.L00): sozialversicherungsrechtliche Einordnung der
  Tätigkeit eines Schluchtenführers, mit Bemerkungen zu §§ 13 und 14 (nicht modelliert).
* OGH 10. 2. 2004, 1 Ob 56/03x: erwähnt das Gesetz im Zusammenhang mit Canyoning (nicht § 4).

Zur Zählung der zehn Jahre nach § 4 Abs 4: Volltextsuche nach ‚zehn Jahre noch nicht verstrichen‘ und ‚seit dem Widerruf‘ bei Vwgh,
Lvwg und Justiz (23. 12. 2026) ohne Treffer zu diesem Gesetz (ein Treffer bei Justiz betrifft § 77 UrhG).

Kein Rechtssatz in diesem Modul.

## Befunde

Die Sätze folgen großteils unmittelbar aus den Definitionen (ausgewiesen): Sie halten die Modellregel an ihren Grenzen fest und sind
keine Entdeckung.

* **Ein feststehender Ausschluss schlägt eine offene Verlässlichkeit (`vbg_ausschluss_schlaegt_offen`):** Ist die Verurteilung nach
  Abs 3 nicht getilgt und nicht beschränkt auskunftsfähig, ist die Konzession `nein`, auch wenn die Wertung `verlaesslichSonst` offen ist.
* **Erteilung nur, wenn alles feststeht (`konzession_ja_nur_wenn`):** `ja` setzt Staatsbürgerschaft, 18 Jahre, Eignung und Befähigung
  und keinen Ausschluss nach Abs 3 oder Abs 4 voraus.
* **Zehn Jahre nach dem Widerruf (`widerruf_grenze_beidseitig`):** Am Tag vor dem zehnten Jahrestag des Widerrufs besteht der Ausschluss,
  am Tag nach dem Jahrestag nicht mehr. Am Jahrestag selbst bleibt das Ergebnis offen (ist die Wertung `nein`, ist es `nein`): Nach der
  Zählweise des § 32 Abs 2 AVG und entsprechend § 902 Abs 2 ABGB endete eine Jahresfrist erst mit dem Ablauf des Jahrestags. § 4 Abs 4
  ist aber eine materielle Sperre, für die die direkte Anwendung dieser Zählregeln nicht selbstverständlich ist, und eine Entscheidung dazu
  wurde nicht gefunden. Ebenso sagt das Gesetz nicht, ob ‚seit dem Widerruf‘ die Zustellung oder die Rechtskraft meint; das Datum ist
  Eingabe. Ein Widerruf nach dem Prüfungstag zählt am Prüfungstag nicht (`widerruf_in_der_zukunft`).
* **Achtzehn Jahre am Prüfungstag (`achtzehn_grenze_beidseitig`):** Die Vollendung des 18. Lebensjahres ist an dem Tag gegeben, an dem
  die achtzehn Jahre voll sind (Lesart, gerechnet über den Geburtstag).

## Nicht modelliert

* § 1 (Geltungsbereich, siehe `VbgBergfG.Geltungsbereich`), § 2 (Begriffe) und § 3 (Konzessionspflicht): ob die Tätigkeit
  konzessionspflichtig ist, prüft dieses Modul nicht.
* Die Unterscheidung nach Bergführer, Canyoning-Führer und Sportkletterlehrer: § 4 Abs 1 nennt die drei Konzessionen mit denselben
  Voraussetzungen, das Modell gilt für alle drei. Die Prüfungen (§§ 5 bis 7), die Anerkennung (§§ 10, 11) und das Verfahren nach
  § 4 Abs 5 bis 7 (ärztliches Zeugnis, Unionsbürger, Drittstaaten, drei Monate Höchstalter der Nachweise): `Antrag.geeignet` und
  `Antrag.fachlichBefaehigt` sind Tatsachen der Eingabe.
* Die Verurteilungen selbst (Art, Gericht, Tilgung) sind Eingaben. Das Modell nimmt die Tilgung nach dem Tilgungsgesetz 1972 als Tatsache.
* § 18 Abs 2 (Widerruf): dieses Modul nimmt das Datum des Widerrufs nach lit b oder c als Eingabe; die Gründe stehen in
  `VbgBergfG.Befugnis`.
* Der Ausflugsverkehr (§ 21) steht in `VbgBergfG.Ausflugsverkehr`; die Verordnungen (Ausbildungskurse, Ausweise, Haftpflicht,
  Ausflugsverkehr) sind nicht gelesen.
* Die Übergangsbestimmungen: § 47 lässt Berechtigungen aus früherem Recht weitergelten (nach der Bergführerordnung zugelassene Sommer- und
  Winterbergführer als konzessionierte Bergführer, Winterbergführer nach Abs 2 nur November bis Mai; Canyoning-Führer mit Prüfung vor dem
  26. Juni 2002; Regeln für Wanderführer und Sportlehrer). Dieses Modul prüft nur neue Anträge (einiges davon steht in
  `VbgBergfG.Befugnis`). § 48 regelt das Inkrafttreten der Novelle
  LGBl.Nr. 5/2020, alte Bergsteigerschulen und eine auf fünf Jahre befristete Erleichterung für Sportkletterschulen.
* § 35 (partieller Berufszugang).
* Strafbestimmungen (§ 46): in `VbgBergfG.Befugnis`.
* Materialien (Erläuternde Bemerkungen zur Novelle 2016 und 2020) nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 1, 3, 4 Vorarlberger Bergführergesetz | `vbg_ausschluss_schlaegt_offen`, `konzession_ja_nur_wenn`, `widerruf_grenze_beidseitig`, `achtzehn_grenze_beidseitig`, `vbg_geltungsbeginn_grenze`

namespace AustrianLawLean.VbgBergfG.Bergfuehrer

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ab diesem Tag gilt § 4 in der verwendeten Fassung LGBl.Nr. 5/2020 (§ 48 Abs 1: Monatserster nach der Kundmachung vom 27. Februar 2020). -/
def geltungsbeginn : Datum := ⟨2020, 3, 1⟩

/-- Die einzige Stelle, an der der Geltungsbeginn wirkt: Für einen Sachverhalt vor `geltungsbeginn` gibt es keine Antwort. -/
def geltend {α : Type} (tag : Datum) (antwort : α) : Option α :=
  if Datum.le geltungsbeginn tag then some antwort else none

/-- Tatsachen und Wertung eines Antrags auf Konzession nach § 4 Abs 1. Jedes Feld ist Pflicht; es gibt keine Voreinstellung. -/
structure Antrag where
  /-- § 4 Abs 1 lit a: österreichische Staatsbürgerschaft oder Gleichstellung (Tatsache). -/
  staatsbuergerschaft : Bool
  /-- Geburtstag der Person, für § 4 Abs 1 lit b. -/
  geburt : Datum
  /-- Tag der Prüfung des Antrags; Fristen werden an ihm gemessen. -/
  pruefung : Datum
  /-- § 4 Abs 3: verurteilt wegen einer vorsätzlichen Handlung mit mehr als einjähriger Strafdrohung oder einer Handlung gegen die Sittlichkeit (Tatsache). -/
  verurteiltNachAbs3 : Bool
  /-- § 4 Abs 3: die Verurteilung ist getilgt oder unterliegt der beschränkten Auskunft (Tatsache). -/
  getilgtOderBeschraenkt : Bool
  /-- § 4 Abs 4: Datum des Widerrufs nach § 18 Abs 2 lit b oder c; `none`, wenn es keinen solchen Widerruf gibt. -/
  widerrufLitBC : Option Datum
  /-- § 4 Abs 1 lit c, körperliche und geistige Eignung, nachgewiesen nach Abs 5 (Tatsache). -/
  geeignet : Bool
  /-- § 4 Abs 2: fachliche Befähigung nachgewiesen (Tatsache). -/
  fachlichBefaehigt : Bool
  /-- § 4 Abs 1 lit c, Verlässlichkeit, soweit Abs 3 und 4 nichts Gegenteiliges sagen. Wertung des Aufrufers. -/
  verlaesslichSonst : Wertung

/-- § 4 Abs 1 lit b: das 18. Lebensjahr ist am Prüfungstag vollendet (Lesart: am Jahrestag der Geburt). -/
def achtzehnVollendet (a : Antrag) : Bool :=
  Datum.le (a.geburt.plusJahre 18) a.pruefung

/-- § 4 Abs 3: Verurteilung, die nicht getilgt ist und nicht der beschränkten Auskunft unterliegt. -/
def abs3Ausschluss (a : Antrag) : Bool :=
  a.verurteiltNachAbs3 && !a.getilgtOderBeschraenkt

/-- § 4 Abs 4: Widerruf nach § 18 Abs 2 lit b oder c bis zum Prüfungstag, und der Prüfungstag liegt vor dem zehnten Jahrestag: die zehn
    Jahre sind jedenfalls noch nicht verstrichen. -/
def abs4Ausschluss (a : Antrag) : Bool :=
  match a.widerrufLitBC with
  | some d => Datum.le d a.pruefung && Datum.lt a.pruefung (d.plusJahre 10)
  | none => false

/-- § 4 Abs 4: der Prüfungstag ist genau der zehnte Jahrestag des Widerrufs; ob die zehn Jahre dann verstrichen sind, sagt das Gesetz nicht. -/
def abs4Jahrestag (a : Antrag) : Bool :=
  match a.widerrufLitBC with
  | some d => Datum.le a.pruefung (d.plusJahre 10) && Datum.le (d.plusJahre 10) a.pruefung
  | none => false

/-- Verlässlichkeit nach § 4 Abs 1 lit c: ein feststehender Ausschluss nach Abs 3 oder 4 ergibt `nein`; am zehnten Jahrestag des Widerrufs
    ist sie offen (außer die Wertung verneint sie); sonst gilt die Wertung. -/
def verlaesslichkeit (a : Antrag) : Wertung :=
  if abs3Ausschluss a || abs4Ausschluss a then Wertung.nein
  else if abs4Jahrestag a then (if a.verlaesslichSonst = .nein then .nein else .offen)
  else a.verlaesslichSonst

/-- Konzession nach § 4 Abs 1: `ja` nur, wenn alle Voraussetzungen feststehen und die Verlässlichkeit bejaht ist. Fehlt eine
    feststehende Voraussetzung oder greift ein Ausschluss, ist es `nein`; sonst die Verlässlichkeits-Wertung. Vor dem Geltungsbeginn
    (Prüfungstag) gibt es keine Antwort (`none`). -/
def konzession (a : Antrag) : Option Wertung :=
  geltend a.pruefung <|
    if !a.staatsbuergerschaft || !achtzehnVollendet a || !a.geeignet || !a.fachlichBefaehigt then Wertung.nein
    else verlaesslichkeit a

/-- Ein Beispiel-Antrag, bei dem alle Voraussetzungen feststehen und die Verlässlichkeit bejaht ist. -/
def beispielAntrag : Antrag :=
  { staatsbuergerschaft := true
    geburt := ⟨2003, 6, 15⟩
    pruefung := ⟨2021, 6, 15⟩
    verurteiltNachAbs3 := false
    getilgtOderBeschraenkt := false
    widerrufLitBC := none
    geeignet := true
    fachlichBefaehigt := true
    verlaesslichSonst := .ja }

/-- Das Beispiel erreicht den Ausgang `ja`. -/
theorem beispiel_konzession_ja : konzession beispielAntrag = some .ja := by decide

/-- Feststehender Ausschluss schlägt offene Wertung: Verurteilung nach Abs 3 ohne Tilgung, Verlässlichkeit offen, ergibt `nein`. -/
theorem vbg_ausschluss_schlaegt_offen :
    konzession { beispielAntrag with verurteiltNachAbs3 := true, verlaesslichSonst := .offen } = some Wertung.nein := by rfl

/-- Die Wertung bleibt offen, wenn keine feststehende Voraussetzung fehlt und kein Ausschluss greift. -/
theorem offen_bleibt_ohne_ausschluss :
    konzession { beispielAntrag with verlaesslichSonst := .offen } = some .offen := by decide

/-- Ohne Staatsbürgerschaft ist die Konzession `nein`, auch bei offener Verlässlichkeit (Beispiel). -/
theorem ohne_staatsbuergerschaft_nein :
    konzession { beispielAntrag with staatsbuergerschaft := false, verlaesslichSonst := .offen } = some Wertung.nein := by rfl

/-- Allsatz zu § 4 Abs 3: ab dem Geltungsbeginn bekommt jede Person mit einem Ausschluss nach Abs 3 `nein`. -/
theorem vbg_abs3_ausschluss_allgemein (a : Antrag) (hg : Datum.le geltungsbeginn a.pruefung = true)
    (h : abs3Ausschluss a = true) : konzession a = some Wertung.nein := by
  unfold konzession geltend verlaesslichkeit
  simp [h, hg]

example : konzession { beispielAntrag with verurteiltNachAbs3 := true } = some Wertung.nein :=
  vbg_abs3_ausschluss_allgemein _ (by decide) (by decide)

/-- Allsatz zu § 4 Abs 1 lit a: ab dem Geltungsbeginn ist ohne Staatsbürgerschaft (oder Gleichstellung) die Konzession `nein`. -/
theorem staatsbuergerschaft_allgemein (a : Antrag) (hg : Datum.le geltungsbeginn a.pruefung = true)
    (h : a.staatsbuergerschaft = false) : konzession a = some Wertung.nein := by
  unfold konzession geltend
  simp [h, hg]

example : konzession { beispielAntrag with staatsbuergerschaft := false } = some Wertung.nein :=
  staatsbuergerschaft_allgemein _ (by decide) rfl

/-- Die übrigen fehlenden Merkmale führen ebenso zu `nein`. -/
example : konzession { beispielAntrag with geeignet := false } = some Wertung.nein ∧
    konzession { beispielAntrag with fachlichBefaehigt := false } = some Wertung.nein := by decide

/-- Allsatz: `ja` setzt den Geltungsbeginn, Staatsbürgerschaft, 18 Lebensjahre, Eignung, Befähigung und keinen Ausschluss nach
    Abs 3 und 4 voraus. -/
theorem konzession_ja_nur_wenn (a : Antrag) (h : konzession a = some .ja) :
    Datum.le geltungsbeginn a.pruefung = true ∧ a.staatsbuergerschaft = true ∧ achtzehnVollendet a = true ∧ a.geeignet = true ∧
      a.fachlichBefaehigt = true ∧ abs3Ausschluss a = false ∧ abs4Ausschluss a = false := by
  unfold konzession geltend verlaesslichkeit at h
  split at h
  · rename_i hg
    refine ⟨hg, ?_⟩
    injection h with h
    split at h
    · cases h
    · split at h
      · cases h
      · simp_all
  · cases h

example : achtzehnVollendet beispielAntrag = true :=
  (konzession_ja_nur_wenn _ beispiel_konzession_ja).2.2.1

/-- § 4 Abs 1 lit b, Grenze: am Tag vor dem 18. Geburtstag fehlt das Alter, am Geburtstag selbst ist es vollendet. -/
theorem achtzehn_grenze_beidseitig :
    achtzehnVollendet { beispielAntrag with pruefung := ⟨2021, 6, 14⟩ } = false ∧
    achtzehnVollendet { beispielAntrag with pruefung := ⟨2021, 6, 15⟩ } = true := by decide

/-- Geltungsbeginn, beide Seiten: am 29. Februar 2020 keine Antwort, am 1. März 2020 die Antwort des Gesetzes. -/
theorem vbg_geltungsbeginn_grenze :
    konzession { beispielAntrag with geburt := ⟨2000, 1, 1⟩, pruefung := ⟨2020, 2, 29⟩ } = none ∧
    konzession { beispielAntrag with geburt := ⟨2000, 1, 1⟩, pruefung := ⟨2020, 3, 1⟩ } = some .ja := by decide

/-- § 4 Abs 4: Ein Widerruf nach dem Prüfungstag zählt an diesem Tag nicht; am Tag des Widerrufs zählt er. -/
theorem widerruf_in_der_zukunft :
    konzession { beispielAntrag with widerrufLitBC := some ⟨2035, 1, 1⟩, pruefung := ⟨2026, 1, 1⟩ } = some .ja ∧
    konzession { beispielAntrag with widerrufLitBC := some ⟨2026, 1, 2⟩, pruefung := ⟨2026, 1, 1⟩ } = some .ja ∧
    konzession { beispielAntrag with widerrufLitBC := some ⟨2026, 1, 1⟩, pruefung := ⟨2026, 1, 1⟩ } = some .nein := by decide

/-- § 4 Abs 4, Grenze: am Tag vor dem zehnten Jahrestag des Widerrufs `nein`, am Jahrestag offen, am Tag danach gilt wieder die
    Wertung. -/
theorem widerruf_grenze_beidseitig :
    konzession { beispielAntrag with widerrufLitBC := some ⟨2020, 3, 1⟩, pruefung := ⟨2030, 2, 28⟩, verlaesslichSonst := .offen } = some Wertung.nein ∧
    konzession { beispielAntrag with widerrufLitBC := some ⟨2020, 3, 1⟩, pruefung := ⟨2030, 3, 1⟩, verlaesslichSonst := .ja } = some .offen ∧
    konzession { beispielAntrag with widerrufLitBC := some ⟨2020, 3, 1⟩, pruefung := ⟨2030, 3, 1⟩, verlaesslichSonst := .nein } = some .nein ∧
    konzession { beispielAntrag with widerrufLitBC := some ⟨2020, 3, 1⟩, pruefung := ⟨2030, 3, 2⟩, verlaesslichSonst := .ja } = some .ja := by
  decide

end AustrianLawLean.VbgBergfG.Bergfuehrer
