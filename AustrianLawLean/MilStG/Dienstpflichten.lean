import AustrianLawLean.MilStG.Rahmen

/-!
# Militärstrafgesetz 1970: Wachverfehlung, militärisches Geheimnis, Meldungen, Diebstahl und Heeresgut (§§ 24 bis 32 MilStG)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 10005361. `gefahr` meint die Gefahr für das Leben, die Gesundheit oder die körperliche Sicherheit von Menschen oder
die Gefahr eines erheblichen Nachteils (§ 2 Z 4, `MilStG.Rahmen.erheblicherNachteil`), wenigstens fahrlässig herbeigeführt.

Fassung: RIS, Bundesrecht, Militärstrafgesetz, Gesetzesnummer `10005361`: § 24 (`NOR12059538`), § 25 (`NOR12059539`), § 26
(`NOR12059540`), § 27 (`NOR12059541`), § 28 (`NOR12059542`), § 29 (`NOR12059543`), § 30 (`NOR12059544`), § 31 (`NOR12059545`), § 32
(`NOR40023093`). Abgerufen am 29. Dezember 2026.

## Geltungsbeginn

1. Jänner 1975, bei § 32 1. Jänner 2002 (die Fassung von 1988 bis 2001 ist nicht gelesen). Eine Tat davor ist `offen`.

## Zitate

* **§ 24 Abs 2 MilStG:** „Wer durch die Tat nach Abs. 1, wenn auch nur fahrlässig, eine Gefahr für das Leben, die Gesundheit oder die
  körperliche Sicherheit von Menschen oder die Gefahr eines erheblichen Nachteils (§ 2 Z 4) herbeiführt, ist mit Freiheitsstrafe bis zu
  zwei Jahren, wenn er aber überdies die Tat im Einsatz begeht, mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 26 Abs 1 MilStG:** „Wer ein militärisches Geheimnis preisgibt, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 28 MilStG:** „Wegen vorsätzlicher oder fahrlässiger Preisgabe eines militärischen Geheimnisses ist auch zu bestrafen, wer das
  militärische Geheimnis zwar als Soldat erfahren hat, aber erst nach Beendigung seiner Dienstzeit preisgibt.“
* **§ 31 Abs 2 MilStG:** „Mit Freiheitsstrafe bis zu einem Jahr ist zu bestrafen, wer einen anderen Soldaten bestiehlt.“

## Rechtsprechung

* OGH RS0109696 (13Os23/98, 4. 3. 1998), ECLI:AT:OGH0002:1998:RS0109696: »Der Wachkommandant (§ 23 Abs 1 ADV) kommt gemäß § 2 Z 3 MilStG als
  Täter des Sonderdeliktes nach § 24 Abs 1 Z 3 MilStG nicht in Betracht (vgl demgegenüber § 22 Abs 1 zweiter Satz ADV).«
* OGH RS0087257 (12Os190/73, 19. 2. 1974), ECLI:AT:OGH0002:1974:RS0087257: »Nach dem § 24 Abs 2 MilStG ist eine im Einsatz begangene
  vorsätzliche Wachverfehlung nur dann zum Verbrechen qualifiziert, wenn der Täter dadurch wenigstens fahrlässig eine Gefahr für das Leben,
  die Gesundheit oder die körperliche Sicherheit von Menschen oder die Gefahr eines erheblichen Nachteils im Sinne des § 2 Z 4 MilStG
  herbeiführt, wobei es sich jeweils um eine konkrete Gefährdung handeln muß.«
* OGH RS0087264 (12Os190/73, 19. 2. 1974): nicht mit jeder im Einsatz begangenen vorsätzlichen Wachverfehlung ist schon eine konkrete
  Gefahr verbunden.
* OGH RS0087267 (9Os79/71, 12Os177/72), ECLI:AT:OGH0002:1971:RS0087267: die nicht qualifizierte fahrlässige Wachverfehlung ist seit dem
  1. Jänner 1971 nicht mehr gerichtlich strafbar.
* OGH RS0087271 (9Os22/81, 10. 3. 1981), ECLI:AT:OGH0002:1981:RS0087271: »"Kameradschaftsdiebstahl" gemäß § 31 Abs 2 MilStG kann nur an
  Sachen im Eigentum anderer Soldaten, nicht aber an Ausrüstungsgegenständen begangen werden, die ein Soldat bloß innehat und die auch
  nicht im Eigentum eines dritten Soldaten stehen.«
* OGH RS0087356 (11Os140/72, 15. 12. 1972), zu früherem Recht (§ 67 StG, Staatsschutzgesetz): § 26 ist wegen seiner Subsidiarität nicht
  anzuwenden, wenn die strengere Verratsbestimmung greift (heute § 26 Abs 3).

Abfragen (31. 12. 2026, nur Rechtssätze, „MilStG § n“, Justiz): § 24: 4; § 25: 1; § 26: 1; § 31: 1; §§ 27, 28, 29, 30, 32: 0.

## Befunde

* Nach § 24 (ohne die Qualifikationen des § 38, `MilStG.Einsatz`) ist die vorsätzliche Wachverfehlung ohne Gefahr mit bis zu einem Jahr bedroht; im Einsatz steigt der Rahmen erst, wenn **zusätzlich** eine
  Gefahr herbeigeführt ist (`wache_einsatz_ohne_gefahr`). Die fahrlässige Wachverfehlung ist nur mit Gefahr strafbar
  (`wache_fahrlaessig_ohne_gefahr`). Im Einsatz zur militärischen Landesverteidigung geht der höhere Rahmen des § 38 Abs 1 vor.
* Die Subsidiaritätsklausel steht in § 26 Abs 3 für die Abs 1 und 2 desselben Paragraphen; § 27 (fahrlässige Preisgabe) nennt keine.
* Die Gefahr ist bei § 29 nach dem Satzbau (Schlussteil zu allen drei Ziffern) für jede der drei Handlungen verlangt. § 30 nennt nur ‚die im
  § 29 angeführte Tat‘; dass die Gefahr dazugehört, ist eine Lesart, ohne Gefahr antwortet `meldungFahrlaessig` `offen`.
* Der Kameradschaftsdiebstahl setzt nach RS0087271 eine Sache im Eigentum eines Soldaten voraus; Ausrüstung, die einer nur innehat, genügt
  nicht (`kameradschaft_ausruestung`).

## Nicht modelliert

* **Geldstrafe in Tagessätzen** (§ 27 erster Fall): nicht gerechnet.
* **Diebstahl selbst** (§§ 127 ff StGB) ist Eingabe `diebstahl`; die Strafrahmen der §§ 128 bis 131 StGB sind nicht gerechnet.
* **Konkurrenz zum StGB**, etwa §§ 125, 126 (vorsätzliche Sachbeschädigung) zu § 32: nicht gerechnet.
-/

-- Modultabelle: §§ 24 bis 32 MilStG (Wachverfehlung, Geheimnis, Meldungen, militärischer Diebstahl, Heeresgut) | `wache_einsatz_ohne_gefahr`, `kameradschaft_ausruestung`

namespace AustrianLawLean.MilStG.Dienstpflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder ofBool)
open AustrianLawLean.MilStG.Rahmen

/-- Art der Wachverfehlung nach § 24 Abs 1. -/
inductive Wachverfehlung where
  /-- Z 1: sich außerstande setzen, den befohlenen Wachdienst zu versehen. -/
  | ausserstande
  /-- Z 2: als Wache den zugewiesenen Bereich verlassen oder ihm fernbleiben. -/
  | verlassen
  /-- Z 3: als Wache den Dienst sonst nicht oder mangelhaft versehen. -/
  | mangelhaft
  deriving DecidableEq, Repr

/-- Erfüllt die Person den Tätertatbestand: Z 2 und Z 3 nur als Wache (§ 2 Z 3: Posten, Streife, Bedeckung, Wachbereitschaft), Z 1 auch
    davor. Ein Wachkommandant ist nach RS0109696 keine Wache im Sinne der Z 3; die Eingabe `istWache` ist dann `false`. -/
def taugt (art : Wachverfehlung) (istWache : Bool) : Bool :=
  match art with
  | .ausserstande => true
  | _ => istWache

/-- § 24, vorsätzliche Wachverfehlung. Bis zu einem Jahr; mit `gefahr` bis zu zwei Jahren; mit Gefahr und `imEinsatz` sechs Monate bis
    zu fünf Jahren.

@key 10005361/p24/abs1
@key 10005361/p24/abs2 -/
def wachverfehlung (tat : Datum) (art : Wachverfehlung) (istWache vorsaetzlich : Bool) (gefahr : Wertung) (imEinsatz unter21 : Bool) :
    Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975) (ofBool (taugt art istWache && vorsaetzlich)) .nein unter21
    (stufe gefahr (if imEinsatz then .vonBis 6 60 else .bisZu 24) (.bisZu 12))

/-- **Rechtsprechungssatz** (OGH RS0087257, ECLI:AT:OGH0002:1974:RS0087257): Ohne konkrete Gefahr bleibt es auch im Einsatz beim
    Grundrahmen des § 24 von bis zu einem Jahr (§ 38 Abs 2 und 3 bleiben unberührt). -/
theorem wache_einsatz_ohne_gefahr (tat : Datum) (h : Datum.lt tat geltungsbeginn1975 = false) (art : Wachverfehlung) (w : Bool)
    (hw : taugt art w = true) : wachverfehlung tat art w true .nein true false = .bisZu 12 := by
  simp [wachverfehlung, entscheide, ofBool, stufe, h, hw]

example : wachverfehlung ⟨2026, 3, 1⟩ .verlassen true true .nein false false = .bisZu 12 := by decide
example : wachverfehlung ⟨2026, 3, 1⟩ .verlassen true true .ja false false = .bisZu 24 := by decide
example : wachverfehlung ⟨2026, 3, 1⟩ .verlassen true true .ja true false = .vonBis 6 60 := by decide
example : wachverfehlung ⟨2026, 3, 1⟩ .verlassen true true .offen true false = .offen := by decide
example : wachverfehlung ⟨2026, 3, 1⟩ .mangelhaft false true .nein false false = .keinTatbestand := by decide
example : wachverfehlung ⟨2026, 3, 1⟩ .ausserstande false true .nein false false = .bisZu 12 := by decide

/-- § 25, die im § 24 angeführte Tat fahrlässig begangen: strafbar nur, wenn dadurch eine Gefahr herbeigeführt wird, dann bis zu einem
    Jahr.

@key 10005361/p25/t1 -/
def wachverfehlungFahrlaessig (tat : Datum) (art : Wachverfehlung) (istWache fahrlaessig : Bool) (gefahr : Wertung) (unter21 : Bool) :
    Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975) (und (ofBool (taugt art istWache && fahrlaessig)) gefahr) .nein unter21 (.bisZu 12)

/-- Ohne Gefahr ist die fahrlässige Wachverfehlung nicht strafbar (vgl RS0087267). -/
theorem wache_fahrlaessig_ohne_gefahr (tat : Datum) (h : Datum.lt tat geltungsbeginn1975 = false) (art : Wachverfehlung) (w f u : Bool) :
    wachverfehlungFahrlaessig tat art w f .nein u = .keinTatbestand := by
  cases art <;> cases w <;> cases f <;> simp [wachverfehlungFahrlaessig, entscheide, und, ofBool, taugt, h]

example : wachverfehlungFahrlaessig ⟨2026, 3, 1⟩ .verlassen true true .ja false = .bisZu 12 := by decide
example : wachverfehlungFahrlaessig ⟨2026, 3, 1⟩ .verlassen true true .nein false = .keinTatbestand := by decide

/-- § 2 Z 6, militärisches Geheimnis: militärisch bedeutsam und entweder ausdrücklich als geheim bezeichnet oder seiner Art nach
    offenbar nicht ohne Gefahr für die Erfüllung einer Aufgabe des Bundesheeres preiszugeben.

@key 10005361/p2/z6 -/
def militaerischesGeheimnis (bedeutsam : Wertung) (alsGeheimBezeichnet : Bool) (offenbarGefaehrlich : Wertung) : Wertung :=
  und bedeutsam (oder (ofBool alsGeheimBezeichnet) offenbarGefaehrlich)

example : militaerischesGeheimnis .ja true .nein = .ja := by decide
example : militaerischesGeheimnis .nein true .ja = .nein := by decide
example : militaerischesGeheimnis .ja false .nein = .nein := by decide

/-- § 28 und § 1: Wer kann wegen Preisgabe bestraft werden? Ein Soldat, und wer das Geheimnis als Soldat erfahren hat, auch nach Ende
    der Dienstzeit.

@key 10005361/p28/t1 -/
def taeterGeheimnis (istSoldat alsSoldatErfahren : Bool) : Bool := istSoldat || alsSoldatErfahren

/-- Nach Ende der Dienstzeit bleibt strafbar, wer das Geheimnis als Soldat erfahren hat (§ 28). -/
theorem geheimnis_nach_dienst : taeterGeheimnis false true = true ∧ taeterGeheimnis false false = false := by decide

/-- § 26, vorsätzliche Preisgabe. `geheimnis` ist `militaerischesGeheimnis`; `gefahr` führt zu ein bis zehn Jahren (Abs 2), sonst bis
    zu zwei Jahren (Abs 1); Abs 3 lässt die Bestimmungen hinter strengere zurücktreten.

@key 10005361/p26/abs1
@key 10005361/p26/abs2
@key 10005361/p26/abs3 -/
def preisgabe (tat : Datum) (istSoldat alsSoldatErfahren vorsaetzlich : Bool) (geheimnis gefahr strengerAnderswo : Wertung)
    (unter21 : Bool) : Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975) (und (ofBool (taeterGeheimnis istSoldat alsSoldatErfahren && vorsaetzlich)) geheimnis)
    strengerAnderswo unter21 (stufe gefahr (.vonBis 12 120) (.bisZu 24))

/-- § 27, fahrlässige Preisgabe: bis zu sechs Monate, mit Gefahr bis zu einem Jahr. Keine Subsidiaritätsklausel.

@key 10005361/p27/t1 -/
def preisgabeFahrlaessig (tat : Datum) (istSoldat alsSoldatErfahren fahrlaessig : Bool) (geheimnis gefahr : Wertung) (unter21 : Bool) :
    Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975) (und (ofBool (taeterGeheimnis istSoldat alsSoldatErfahren && fahrlaessig)) geheimnis)
    .nein unter21 (stufe gefahr (.bisZu 12) (.bisZu 6))

/-- Fahrlässig ist der Rahmen mit Gefahr höchstens ein Jahr. -/
theorem preisgabe_fahrlaessig_mit_gefahr (tat : Datum) (h : Datum.lt tat geltungsbeginn1975 = false) (a : Bool) :
    preisgabeFahrlaessig tat a true true .ja .ja false = .bisZu 12 := by
  cases a <;> simp [preisgabeFahrlaessig, taeterGeheimnis, entscheide, und, ofBool, stufe, h]

example : preisgabe ⟨2026, 3, 1⟩ true true true .ja .nein .nein false = .bisZu 24 := by decide
example : preisgabe ⟨2026, 3, 1⟩ true true true .ja .ja .nein false = .vonBis 12 120 := by decide
example : preisgabe ⟨2026, 3, 1⟩ true true true .ja .ja .ja false = .verdraengt := by decide
example : preisgabe ⟨2026, 3, 1⟩ false true true .ja .nein .nein false = .bisZu 24 := by decide
example : preisgabe ⟨2026, 3, 1⟩ false false true .ja .nein .nein false = .keinTatbestand := by decide
example : preisgabe ⟨2026, 3, 1⟩ true true true .offen .nein .nein false = .offen := by decide
example : preisgabeFahrlaessig ⟨2026, 3, 1⟩ true true true .ja .nein false = .bisZu 6 := by decide
example : preisgabeFahrlaessig ⟨2026, 3, 1⟩ true true true .ja .offen false = .offen := by decide

/-- Die Handlung nach § 29 Z 1 bis 3. -/
inductive Meldefehler where
  /-- Z 1: eine wichtige Meldung unrichtig erstattet. -/
  | unrichtigErstattet
  /-- Z 2: eine wichtige Meldung nicht oder verspätet erstattet oder eine wichtige Meldung oder einen wichtigen Befehl nicht,
      unrichtig oder verspätet weitergegeben. -/
  | nichtOderSpaet
  /-- Z 3: weitergegeben, ohne auf eine ihm bekannte Unrichtigkeit aufmerksam zu machen. -/
  | ohneHinweisAufUnrichtigkeit
  deriving DecidableEq, Repr

/-- § 29. `wichtig`: die Meldung oder der Befehl ist wichtig (§ 2 Z 7 oder 8, Wertung); `vorsaetzlich`; `gefahr`; mit `imEinsatz` sechs
    Monate bis zu fünf Jahren, sonst bis zu zwei Jahren. Die Ziffer ändert den Rahmen nicht; Z 3 verlangt, dass dem
    Täter die Unrichtigkeit bekannt ist (`kenntUnrichtigkeit`).

@key 10005361/p29/t1
@key 10005361/p29/z1
@key 10005361/p29/z2
@key 10005361/p29/z3 -/
def meldung (tat : Datum) (art : Meldefehler) (wichtig : Wertung) (vorsaetzlich kenntUnrichtigkeit : Bool) (gefahr : Wertung) (imEinsatz unter21 : Bool) :
    Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975) (und (und wichtig (ofBool (vorsaetzlich && (decide (art ≠ .ohneHinweisAufUnrichtigkeit) || kenntUnrichtigkeit)))) gefahr) .nein unter21
    (if imEinsatz then .vonBis 6 60 else .bisZu 24)

/-- Ohne Kenntnis der Unrichtigkeit ist die Weitergabe nach Z 3 nicht strafbar. -/
theorem meldung_z3_ohne_kenntnis (tat : Datum) (h : Datum.lt tat geltungsbeginn1975 = false) (w g : Wertung) (v e u : Bool) :
    meldung tat .ohneHinweisAufUnrichtigkeit w v false g e u = .keinTatbestand := by
  cases w <;> cases g <;> cases v <;> simp [meldung, entscheide, und, ofBool, h]

/-- § 30, fahrlässig begangen: bis zu einem Jahr. Ob die Gefahr des § 29 auch hier verlangt ist, ist eine Lesart; ohne Gefahr `offen`.

@key 10005361/p30/t1 -/
def meldungFahrlaessig (tat : Datum) (wichtig : Wertung) (fahrlaessig : Bool) (gefahr : Wertung) (unter21 : Bool) : Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975) (und (und wichtig (ofBool fahrlaessig)) (oder gefahr .offen)) .nein unter21 (.bisZu 12)

example : meldung ⟨2026, 3, 1⟩ .nichtOderSpaet .ja true false .ja false false = .bisZu 24 := by decide
example : meldung ⟨2026, 3, 1⟩ .nichtOderSpaet .ja true false .ja true false = .vonBis 6 60 := by decide
example : meldung ⟨2026, 3, 1⟩ .unrichtigErstattet .ja true false .nein false false = .keinTatbestand := by decide
example : meldung ⟨2026, 3, 1⟩ .unrichtigErstattet .nein true false .ja false false = .keinTatbestand := by decide
example : meldung ⟨2026, 3, 1⟩ .ohneHinweisAufUnrichtigkeit .ja true true .ja false false = .bisZu 24 := by decide
example : meldungFahrlaessig ⟨2026, 3, 1⟩ .ja true .ja false = .bisZu 12 := by decide
example : meldungFahrlaessig ⟨2026, 3, 1⟩ .ja true .nein false = .offen := by decide
example : meldungFahrlaessig ⟨2026, 3, 1⟩ .nein true .ja false = .keinTatbestand := by decide

/-- § 31. `diebstahl`: ein Diebstahl (§ 127 StGB) liegt vor; Abs 1: `einsatzLage` (Ausnützung der durch den Einsatz geschaffenen
    außerordentlichen Lage), `gefahr` (Z 2), `bewachungssache` (Z 3); Abs 2: `sacheImEigentumEinesAnderenSoldaten` (RS0087271).
    Abs 1: bis zu drei Jahren; sonst Abs 2: bis zu einem Jahr.

@key 10005361/p31/abs1
@key 10005361/p31/abs2 -/
def militaerischerDiebstahl (tat : Datum) (diebstahl einsatzLage bewachungssache sacheImEigentumEinesAnderenSoldaten : Bool)
    (gefahr : Wertung) (unter21 : Bool) : Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn1975)
    (und (ofBool diebstahl) (oder (oder (ofBool (einsatzLage || bewachungssache)) gefahr) (ofBool sacheImEigentumEinesAnderenSoldaten)))
    .nein unter21
    (stufe (oder (ofBool (einsatzLage || bewachungssache)) gefahr) (.bisZu 36) (.bisZu 12))

/-- **Anwendung** von OGH RS0087271 (das Eigentum ist Eingabe, ECLI:AT:OGH0002:1981:RS0087271): Ausrüstung, die ein anderer Soldat nur innehat und die
    keinem Soldaten gehört, begründet keinen Kameradschaftsdiebstahl; ohne Abs 1 erfasst § 31 die Tat nicht. -/
theorem kameradschaft_ausruestung (tat : Datum) (h : Datum.lt tat geltungsbeginn1975 = false) (u : Bool) :
    militaerischerDiebstahl tat true false false false .nein u = .keinTatbestand := by
  cases u <;> simp [militaerischerDiebstahl, entscheide, und, oder, ofBool, h]

example : militaerischerDiebstahl ⟨2026, 3, 1⟩ true false false true .nein false = .bisZu 12 := by decide
example : militaerischerDiebstahl ⟨2026, 3, 1⟩ true false true true .nein false = .bisZu 36 := by decide
example : militaerischerDiebstahl ⟨2026, 3, 1⟩ true false false false .ja false = .bisZu 36 := by decide
example : militaerischerDiebstahl ⟨2026, 3, 1⟩ true false false true .offen false = .offen := by decide
example : militaerischerDiebstahl ⟨2026, 3, 1⟩ false true true true .ja false = .keinTatbestand := by decide

/-- § 32, Beschädigung von Heeresgut. `heeresgut`: die Sache gehört dem Bundesheer oder ist für dieses oder für den Einsatz bestimmt;
    `zerstoertOderPreisgegeben`: zerstört, beschädigt, unbrauchbar gemacht oder preisgegeben; `grobFahrlaessig` (Wertung);
    `schadenCent`: fahrlässig verursachter Schaden an der Sache in Cent, verlangt mehr als 2 000 Euro; `gefahrVielen`: Gefahr für Leben,
    Gesundheit oder körperliche Sicherheit einer größeren Zahl von Menschen; `gefahrNachteil`. Bis zu einem Jahr.

@key 10005361/p32/t1 -/
def heeresgut (tat : Datum) (heeresgut zerstoertOderPreisgegeben : Bool) (grobFahrlaessig gefahrVielen gefahrNachteil : Wertung)
    (schadenCent : Nat) (unter21 : Bool) : Rahmen :=
  entscheide (Datum.lt tat geltungsbeginn2002)
    (und (und (ofBool (heeresgut && zerstoertOderPreisgegeben && decide (200000 < schadenCent))) grobFahrlaessig)
      (oder gefahrVielen gefahrNachteil)) .nein unter21 (.bisZu 12)

/-- Ein Schaden von genau 2 000 Euro genügt nicht. -/
theorem heeresgut_2000 (tat : Datum) (h : Datum.lt tat geltungsbeginn2002 = false) (a b u : Bool) (g v n : Wertung) :
    heeresgut tat a b g v n 200000 u = .keinTatbestand := by
  cases g <;> cases v <;> cases n <;> simp [heeresgut, entscheide, und, oder, ofBool, h]

example : heeresgut ⟨2026, 3, 1⟩ true true .ja .ja .nein 200001 false = .bisZu 12 := by decide
example : heeresgut ⟨2026, 3, 1⟩ true true .ja .nein .nein 200001 false = .keinTatbestand := by decide
example : heeresgut ⟨2026, 3, 1⟩ true true .offen .ja .nein 200001 false = .offen := by decide
example : heeresgut ⟨2001, 3, 1⟩ true true .ja .ja .nein 900000 false = .offen := by decide

end AustrianLawLean.MilStG.Dienstpflichten
