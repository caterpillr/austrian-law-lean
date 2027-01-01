import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.OFG.Tatbestaende

/-!
# Rentenfürsorge und Sterbegeld: §§ 11 Abs 2, 5, 6, 10 bis 12 und 12a OFG 1947

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Opferfürsorgegesetz (OFG), BGBl. Nr. 183/1947, Gesetzesnummer 10008113:
§ 11 (`NOR40170130`, seit 1. 7. 2015), § 12a (`NOR40019740`, seit 1. 1. 2002). Die Jahresbeträge stehen in den Anmerkungen
des RIS zu § 11 und § 12a (zuletzt BGBl. II Nr. 247/2025 ab 1. 1. 2026) und, für 2027, aus der Verordnung BGBl. II Nr. 409/2026, Art. II
(kundgemacht am 30. Dezember 2026, im konsolidierten § 11 am 1. Jänner 2027 noch nicht eingearbeitet), und gelten je
Kalenderjahr. Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 11 Abs 2 OFG** (Auszug): „Zur Opferrente erhalten Opfer, die aus den Gründen des § 1 in Haft waren, vom Ersten des
  Monats an, in dem sie das 65. Lebensjahr vollenden, eine Zulage von 38,59 €“.
* **§ 11 Abs 5 OFG** (Auszug): „Die Unterhaltsrente beträgt monatlich für a) anspruchsberechtigte Opfer 832,47 €“,
  „b) anspruchsberechtigte Hinterbliebene 753,25 €“, „c) anspruchsberechtigte Opfer, die verheiratet sind oder in
  Lebensgemeinschaft leben 1 076,79 €“.
* **§ 11 Abs 5 OFG** (Auszug): „Besitzt jedoch ein alleinstehendes Opfer nach lit. a keinen Anspruch auf Opferrente, ist die
  Unterhaltsrente insoweit zu leisten, als das Einkommen des Opfers die sich aus Abs. 7 zweiter Satz ergebende
  Einkommensgrenze nicht erreicht. Abs. 7 letzter Satz ist in diesem Fall anzuwenden.“
* **§ 11 Abs 6 OFG** (Auszug): „Witwen (Witwer), Lebensgefährtinnen (Lebensgefährten) und Waisen nach Opfern, die Inhaber
  einer Amtsbescheinigung waren oder nach Opfern, die, wenn sie noch am Leben wären, einen Anspruch auf Ausstellung einer
  Amtsbescheinigung hätten, erhalten, ohne dass ein Anspruch auf Zuerkennung einer Amtsbescheinigung gegeben ist,
  Hinterbliebenenrente gemäß Abs. 3 und Unterhaltsrente gemäß Abs. 5.“
* **§ 11 Abs 10 OFG** (Auszug): „Empfänger von Blinden- oder Pflegezulage haben Anspruch auf eine weitere Zulage in Höhe von
  € 277,90“.
* **§ 11 Abs 11 OFG** (Auszug): „Alle Empfänger von Renten haben Anspruch auf je eine alljährlich am 1. Mai und am 1. Oktober
  fällig werdende Sonderzahlung in Höhe der für diese Monate jeweils gebührenden Rentenfürsorgeleistungen“.
* **§ 11 Abs 12 OFG** (Auszug): „zum Einkommen zählen auch 30 v. H. des Einkommens des Lebensgefährten.“
* **§ 12a Abs 1 OFG** (Auszug): „Das volle Sterbegeld beträgt 963,35 €“ und „übersteigen diese Leistungen zusammen den
  Betrag von 385,75 €“, „so sind lediglich 385,75 €“.

## Geltungsbeginn

§ 19 Abs 8 Z 2 OFG setzt § 11 Abs 2 und 5 und § 12a Abs 1 in der Eurofassung mit 1. Jänner 2002 in Kraft. § 19 Abs 10 setzt
§ 11 Abs 6 bis 13 in der Fassung BGBl. I Nr. 86/2005 (mit Aufhebung des früheren Abs 7) mit 1. Juli 2005 in Kraft; § 19
Abs 18 setzt § 11 Abs 10 in der Fassung BGBl. I Nr. 57/2015 mit 1. Juli 2015 in Kraft. Die Jahresbeträge sind für 2015 bis
2027 (§ 11) und 2002 bis 2027 (§ 12a) geführt; für andere Jahre gibt die Funktion `none`. Für 2002 bis 2014 nennt die
geltende Fassung des § 11 keine Beträge; sie stehen in früheren Fassungen und sind nicht übernommen.

## Rechtsprechung

Abfragen vom 25. Dezember 2026, Rechtssätze: VwGH `OFG §11` 101 Treffer (100 abgerufen), `OFG §12a` keiner; VfGH `OFG §11` zwei
Treffer (B 123/73, B 106/59, nicht gelesen), `OFG §12a` keiner; OGH und BVwG zu beiden Bestimmungen keiner.
* **VwGH 2009/09/0026** (ECLI:AT:VWGH:2009:2009090026.X01, 24. 6. 2009): Die bis 24 begrenzte Hinterbliebeneneigenschaft eines
  Waisen nach § 1 Abs 3 ist Voraussetzung für die Rente nach § 11 Abs 6 (`abs6`).

## Befunde

* **Verweis ins Leere (`alleinstehend_ohne_opferrente_ohne_einkommen`, `alleinstehend_ohne_opferrente_mit_einkommen_offen`):** § 11 Abs 5 verweist für das alleinstehende Opfer ohne
  Opferrente auf den zweiten und den letzten Satz des Abs 7. Seit 1. Juli 2005 (BGBl. I Nr. 86/2005) ist der frühere Abs 7
  (Beihilfe) aufgehoben und der geltende Abs 7 hat nur einen Satz („Für die Leistung der Unterhaltsrente und der Zulagen gelten
  im übrigen die Vorschriften des Abs. 4 sinngemäß.“). Die frühere Fassung (`NOR40065056`) nannte dort die Grenze
  „Unterhaltsrente zuzüglich eines Betrages von zwei Dritteln der Hinterbliebenenrente“ und einen Mindestbetrag von 5,09 €.
  Ohne jedes anzurechnende Einkommen kommt es auf die Grenze nicht an: Ohne Sonderregel, nach der allgemeinen Grenze (gleich der
  Rente) und nach der früheren höheren Grenze gebührt der Betrag der lit a, und das Modell gibt ihn (**Lesart**). Mit
  Einkommen ist offen, welche Grenze gilt: `none`.
* **Zweiter veralteter Verweis:** § 11 Abs 5 Satz 1 verweist für das anzurechnende Einkommen auf Abs 13. Die frühere Fassung
  (`NOR40065056`) regelte es dort; seit 1. Juli 2005 steht die Anrechnung in Abs 12, Abs 13 betrifft den Anspruch ohne
  Staatsbürgerschaft. **Lesart:** Das Modell rechnet nach Abs 12.
* **Sterbegeld nie negativ und nie unter dem Rest (`sterbegeld_mindestens`):** Angerechnet wird höchstens der Deckel, also
  bleiben vom vollen Sterbegeld immer mindestens das volle abzüglich des Deckels.
* **2005:** Die Anmerkung des RIS nennt 1 003,90 €; BGBl. II Nr. 504/2004 verordnet 1 003,40 €, und diesen Wert führt das
  Modell (`OFG.Anpassung.sterbegeld_reihe`).

**Annahmen:** (1) Die Beträge sind Cent je Monat; `jahr` und `monat` bezeichnen den Monat, für den geleistet wird.
(2) Die berechnete Person hat den Anspruch dem Grunde nach (Amtsbescheinigung,
§ 11 Abs 6 oder Abs 13); das prüft die Rechnung nicht. (3) Einkommen ist der Betrag nach § 13 KOVG ohne Sonderzahlungen und ohne die nicht anzurechnenden Renten (§ 11 Abs 12);
der Aufrufer rechnet ihn aus. (4) Die 30 vH des Einkommens des Lebensgefährten werden in Zehntelcent gerechnet; das Gesetz
ordnet für sie keine Rundung an.

**Eingetragene Partner (§ 17a Abs 2):** „verheiratet“ und Witwen der §§ 11 und 12a umfassen sie sinngemäß.

## Nicht modelliert

* Der Anspruch ohne Staatsbürgerschaft nach § 11 Abs 13 (nur als Voraussetzung genannt, Annahme 2).
* Die nach § 2 Abs 2 OFG sinngemäß anzuwendenden Bestimmungen des KOVG (etwa zu Beginn, Ende und Ruhen der Renten).
* Die Opferrente und die Hinterbliebenenrente der Höhe nach (§ 11 Abs 2 und 3, Verweis auf das KOVG), die Zusammenrechnung
  nach Abs 4.
* Der Erziehungsbeitrag nach Abs 9 (Höhe nach KOVG), die Haushaltsregel des Abs 8.
* Art. VI Abs 4 BGBl. Nr. 614/1987 (zu § 11): Ansprüche der am 31. Dezember 1987 als Kinder oder Waisen Geltenden, die über das
  18. bzw. 25. Lebensjahr hinaus aufrecht bleiben.
* Die Anpassung nach § 11a (`OFG.Anpassung`) und die Einmalzahlungen der §§ 17b ff. (`OFG.Einmalzahlungen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11 Abs 2, 5, 6, 10, 11, 12 und 12a OFG | `unterhaltsrente_2026`, `alleinstehend_ohne_opferrente_ohne_einkommen`, `sterbegeld_2026`

namespace AustrianLawLean.OFG.Rentenfuersorge

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.OFG.Tatbestaende (Verwandtschaft altersgrenze)

/-- § 11 Abs 5 OFG, lit a bis c. -/
inductive Gruppe where
  /-- lit a: anspruchsberechtigtes Opfer. -/
  | opfer
  /-- lit b: anspruchsberechtigte Hinterbliebene. -/
  | hinterbliebene
  /-- lit c: Opfer, verheiratet oder in Lebensgemeinschaft. -/
  | opferVerheiratet
  deriving DecidableEq, Repr

/-- Unterhaltsrente nach § 11 Abs 5 in Cent je Kalenderjahr, 2015 bis 2027 (Anmerkungen 2 bis 4 des RIS; 2027 BGBl. II
Nr. 409/2026): (lit a, lit b, lit c). -/
def satzJahr : Nat → Option (Nat × Nat × Nat)
  | 2015 => some (113230, 103840, 155360)
  | 2016 => some (114590, 105090, 157220)
  | 2017 => some (115510, 105930, 158480)
  | 2018 => some (118050, 108260, 161970)
  | 2019 => some (121120, 111070, 166180)
  | 2020 => some (125480, 115070, 172160)
  | 2021 => some (129870, 119100, 178190)
  | 2022 => some (133770, 122670, 183540)
  | 2023 => some (141750, 130650, 196130)
  | 2024 => some (155500, 143320, 215150)
  | 2025 => some (162650, 149910, 225050)
  | 2026 => some (167040, 153960, 231130)
  | 2027 => some (172720, 159190, 238990)
  | _ => none

/-- § 11 Abs 5 OFG: Satz für die Gruppe im Jahr. -/
def satz (g : Gruppe) (jahr : Nat) : Option Nat :=
  (satzJahr jahr).map fun s => match g with
    | .opfer => s.1
    | .hinterbliebene => s.2.1
    | .opferVerheiratet => s.2.2

/-- Angaben zur Unterhaltsrente. -/
structure Rentenfall where
  gruppe : Gruppe
  /-- § 11 Abs 5 vierter Satz: alleinstehendes Opfer (lit a) ohne Anspruch auf Opferrente. -/
  opferrente : Bool
  /-- Anzurechnendes Einkommen des Opfers oder der Hinterbliebenen je Monat in Cent (§ 11 Abs 12). -/
  einkommen : Nat
  /-- Einkommen des Lebensgefährten in Cent; 30 vH zählen mit (§ 11 Abs 12). -/
  einkommenLebensgefaehrte : Nat
  /-- § 11 Abs 5 sechster Satz: der andere Ehegatte oder Lebensgefährte bezieht schon Unterhaltsrente nach lit c. -/
  partnerBeziehtC : Bool

/-- Anzurechnendes Einkommen in Zehntelcent (§ 11 Abs 12 OFG). -/
def anzurechnenZehntel (f : Rentenfall) : Nat := 10 * f.einkommen + 3 * f.einkommenLebensgefaehrte

/-- § 11 Abs 5 und 12 OFG: Unterhaltsrente in Zehntelcent je Monat. `none` für Jahre ohne Betrag und für das alleinstehende
Opfer ohne Opferrente mit anzurechnendem Einkommen (der Verweis auf Abs 7 geht ins Leere; ohne Einkommen kommt es auf die
Grenze nicht an, dann der volle Betrag der lit a). Bezieht der Partner schon nach lit c, sagt das Gesetz nur, dass
lit c nur einem gebührt, nicht was der andere erhält: `none`. Lit a mit Einkommen eines Lebensgefährten widerspricht sich
(dann gilt lit c): `none`. -/
def unterhaltsrenteZehntel (f : Rentenfall) (jahr : Nat) : Option Nat :=
  match satz f.gruppe jahr with
  | none => none
  | some s =>
    if f.gruppe = .opfer ∧ f.opferrente = false then
      (if f.einkommen = 0 ∧ f.einkommenLebensgefaehrte = 0 then some (10 * s) else none)
    else if f.gruppe = .opfer ∧ f.einkommenLebensgefaehrte ≠ 0 then none
    else if f.gruppe = .opferVerheiratet ∧ f.partnerBeziehtC = true then none
    else some (10 * s - anzurechnenZehntel f)

/-- Zulage nach § 11 Abs 2 OFG in Cent je Monat, 2015 bis 2027 (Anmerkung 1 des RIS; 2027 BGBl. II Nr. 409/2026). -/
def haftZulageJahr : Nat → Option Nat
  | 2015 => some 4960
  | 2016 => some 5020
  | 2017 => some 5060
  | 2018 => some 5170
  | 2019 => some 5300
  | 2020 => some 5490
  | 2021 => some 5680
  | 2022 => some 5850
  | 2023 => some 6190
  | 2024 => some 6790
  | 2025 => some 7100
  | 2026 => some 7290
  | 2027 => some 7540
  | _ => none

/-- § 11 Abs 2 dritter Satz OFG: Zulage für Opfer mit Opferrente, die in Haft waren, ab dem Ersten des Monats, in dem sie 65
werden. Wer an einem Monatsersten geboren ist, vollendet das Lebensjahr nach einer Lesart schon am Vortag; für den Monat davor
ist das Ergebnis `none`. Ein Monat außerhalb von 1 bis 12 ergibt `none`. -/
def haftZulage (geburt : Datum) (opferrente inHaft : Bool) (jahr monat : Nat) : Option Nat :=
  if monat = 0 ∨ 12 < monat then none
  else if !(opferrente && inHaft) then some 0
  else
    let ab := (geburt.jahr + 65) * 12 + geburt.monat
    let jetzt := jahr * 12 + monat
    if decide (ab ≤ jetzt) then haftZulageJahr jahr
    else if decide (geburt.tag = 1) && decide (jetzt + 1 = ab) then none
    else some 0

/-- Weitere Zulage nach § 11 Abs 10 OFG in Cent je Monat (Anmerkung 5 des RIS), ab 1. Juli 2015. Ein Monat außerhalb
von 1 bis 12 ergibt `none`. -/
def blindenZulage (empfaengerBlindenOderPflegezulage : Bool) (jahr monat : Nat) : Option Nat :=
  if monat = 0 ∨ 12 < monat then none
  else if !empfaengerBlindenOderPflegezulage then some 0
  else match jahr with
    | 2015 => if decide (7 ≤ monat) then some 27790 else none
    | 2016 => some 28120
    | 2017 => some 28340
    | 2018 => some 28960
    | 2019 => some 29710
    | 2020 => some 30780
    | 2021 => some 31860
    | 2022 => some 32820
    | 2023 => some 34720
    | 2024 => some 38090
    | 2025 => some 39840
    | 2026 => some 40920
    | 2027 => some 42310
    | _ => none

/-- § 11 Abs 11 OFG: Jahresbezug aus den zwölf Monatsbeträgen und den Sonderzahlungen im Mai und Oktober. -/
def jahresbezug (monatlich : Nat → Nat) : Nat :=
  monatlich 1 + monatlich 2 + monatlich 3 + monatlich 4 + monatlich 5 + monatlich 6 + monatlich 7 + monatlich 8 +
    monatlich 9 + monatlich 10 + monatlich 11 + monatlich 12 + monatlich 5 + monatlich 10

/-- § 11 Abs 6 OFG: Hinterbliebenenrente und Unterhaltsrente ohne Amtsbescheinigung für Witwen, Lebensgefährten und Waisen
nach einem Opfer mit Amtsbescheinigung oder mit Anspruch darauf. Waisen sind nur bis zum Ablauf des Jahres erfasst, in dem
sie das 24. Lebensjahr vollenden (VwGH 2009/09/0026 und 0814/66 mit § 1 Abs 3), außer die Anspruchsberechtigung ist nach § 15
Abs 1 lit c erstreckt: `erstrecktBis` ist das Jahr, bis zu dessen Ende sie bewilligt ist (**Lesart:** die Erstreckung wirkt
auch für die Rente nach § 11 Abs 6; **Annahme:** die Höchstgrenze des § 15 Abs 1 lit c Satz 2 ist darin schon beachtet; `none`:
keine Erstreckung); **Anwendung:** als Waise zählt hier das Kind
(Stiefkind) nach § 1 Abs 3. `weitere` sind bei Lebensgefährten und Waisen die übrigen Voraussetzungen (§ 1 Abs 3 lit b und
§ 11 Abs 3, bei Waisen auch die nach dem KOVG, etwa die Selbsterhaltungsunfähigkeit, VwGH 2003/09/0100); bei Witwen werden
sie nicht gelesen. Vor dem 1. Juli 2005 `none` (die frühere Fassung knüpfte an den Bezug einer Opferrente ab 60 vH MdE,
eines Pflegegeldes oder einer pflegebezogenen Leistung). Die Regel betrifft nur Personen ohne eigenen Anspruch auf eine
Amtsbescheinigung; mit eigener Bescheinigung gilt Abs 3. **Vorausgesetzt** ist § 1 Abs 4 (Staatsbürgerschaft oder Wohnsitz der
hinterbliebenen Person); die Funktion prüft das nicht. -/
def abs6 (stichtag : Datum) (v : Verwandtschaft) (geburt : Datum) (erstrecktBis : Option Nat)
    (opferBescheinigung weitere : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2005, 7, 1⟩ then none
  else match v with
    | .witwe => some opferBescheinigung
    | .lebensgefaehrte => some (Wertung.und weitere opferBescheinigung)
    | .kind =>
      if erstrecktBis.any (fun bis => decide (stichtag.jahr ≤ bis)) then some (Wertung.und weitere opferBescheinigung)
      else match altersgrenze geburt stichtag.jahr with
        | some true => some (Wertung.und weitere opferBescheinigung)
        | some false => some .nein
        | none => some (Wertung.und .offen (Wertung.und weitere opferBescheinigung))
    | .eltern | .grosselternStiefPflege | .enkelGeschwister => some .nein

/-- Volles Sterbegeld und Anrechnungsdeckel nach § 12a Abs 1 OFG in Cent je Kalenderjahr (Anmerkungen 1 und 2 des RIS; 2005 nach BGBl. II Nr. 504/2004, 2027 nach BGBl. II
Nr. 409/2026). -/
def sterbegeldJahr : Nat → Option (Nat × Nat)
  | 2002 => some (97390, 39000)
  | 2003 => some (97880, 39200)
  | 2004 => some (98860, 39590)
  | 2005 => some (100340, 40180)
  | 2006 => some (102850, 41180)
  | 2007 => some (104500, 41840)
  | 2008 => some (106280, 42550)
  | 2009 => some (109890, 44000)
  | 2010 => some (111540, 44660)
  | 2011 => some (112880, 45200)
  | 2012 => some (115930, 46420)
  | 2013 => some (119180, 47720)
  | 2014 => some (122040, 48870)
  | 2015 => some (124110, 49700)
  | 2016 => some (125600, 50300)
  | 2017 => some (126600, 50700)
  | 2018 => some (129390, 51820)
  | 2019 => some (132750, 53170)
  | 2020 => some (137530, 55080)
  | 2021 => some (142340, 57010)
  | 2022 => some (146610, 58720)
  | 2023 => some (155110, 62130)
  | 2024 => some (170160, 68160)
  | 2025 => some (177990, 71300)
  | 2026 => some (182800, 73230)
  | 2027 => some (189020, 75720)
  | _ => none

/-- § 12a Abs 1 OFG: Voraussetzung. `bescheinigungOderGeld`: Inhaber einer Amtsbescheinigung oder Empfänger
wiederkehrender Geldleistungen; `opferausweis` mit Einkommen unter der ungekürzten Unterhaltsrente (lit a, bei Ehe oder
Lebensgemeinschaft lit c). -/
def sterbegeldAnspruch (bescheinigungOderGeld opferausweis verheiratet : Bool) (einkommen jahr : Nat) : Option Bool :=
  if bescheinigungOderGeld then some true
  else if !opferausweis then some false
  else (satz (if verheiratet then .opferVerheiratet else .opfer) jahr).map fun s => decide (einkommen < s)

/-- § 12a Abs 1 OFG: Höhe nach Anrechnung sonstiger einmaliger Leistungen aus Anlass des Todes (ohne die Gebührnisse für das
Sterbevierteljahr), höchstens der Deckel. -/
def sterbegeld (sonstige jahr : Nat) : Option Nat :=
  (sterbegeldJahr jahr).map fun s => s.1 - min sonstige s.2

/-- § 12a Abs 2 OFG: Empfänger des Restes nach den Bestattungskosten. -/
inductive Empfaenger where
  | ehegatte | lebensgefaehrte | kinder | eltern | niemand
  deriving DecidableEq, Repr

/-- § 12a Abs 2 Satz 2 OFG: Reihenfolge des Restes. Je Person: `none` = nicht vorhanden, sonst ob sie mit dem Verstorbenen
in häuslicher Gemeinschaft gelebt hat. Lebte die erste vorhandene Person in der Gemeinschaft, erhält sie den Rest. Lebte sie
nicht darin, eine spätere aber schon, sagt der Satz nicht, ob der Rest weitergeht: `none`. -/
def restEmpfaenger (ehegatte lebensgefaehrte kinder eltern : Option Bool) : Option Empfaenger :=
  let reihe := [(ehegatte, Empfaenger.ehegatte), (lebensgefaehrte, .lebensgefaehrte), (kinder, .kinder), (eltern, .eltern)]
  match reihe.filter (fun p => p.1.isSome) with
  | [] => some .niemand
  | (some true, e) :: _ => some e
  | _ :: rest => if rest.any (fun p => p.1 == some true) then none else some .niemand

/-! ## Beispiele, Grenzen und Sätze -/

/-- § 11 Abs 2, 5, 10 und § 12a OFG nach der Verordnung BGBl. II Nr. 409/2026: die Werte 2027 neben denen 2026; für 2028
sind keine bekannt. -/
theorem ofg_betraege_2027 :
    satz .opfer 2026 = some 167040 ∧ satz .hinterbliebene 2026 = some 153960 ∧
    satz .opferVerheiratet 2026 = some 231130 ∧ satz .opfer 2027 = some 172720 ∧ satz .hinterbliebene 2027 = some 159190 ∧
    satz .opferVerheiratet 2027 = some 238990 ∧ satz .opfer 2028 = none ∧
    haftZulageJahr 2027 = some 7540 ∧ haftZulageJahr 2028 = none ∧
    blindenZulage true 2027 1 = some 42310 ∧ blindenZulage true 2027 13 = none ∧ blindenZulage true 2028 1 = none ∧
    sterbegeld 0 2027 = some 189020 ∧ sterbegeld 100000 2027 = some 113300 ∧ sterbegeld 0 2028 = none := by decide

/-- Ein Opfer ohne Partner mit 1 000 € Einkommen und Opferrente im Jahr 2026. -/
def beispielRente : Rentenfall :=
  { gruppe := .opfer, opferrente := true, einkommen := 100000, einkommenLebensgefaehrte := 0, partnerBeziehtC := false }

/-- § 11 Abs 5: 1 670,40 € abzüglich 1 000 € sind 670,40 € (in Zehntelcent). -/
theorem unterhaltsrente_2026 :
    unterhaltsrenteZehntel beispielRente 2026 = some 670400 ∧
    unterhaltsrenteZehntel { beispielRente with einkommen := 167040 } 2026 = some 0 ∧
    unterhaltsrenteZehntel { beispielRente with einkommen := 200000 } 2026 = some 0 := by decide

/-- § 11 Abs 12: 30 vH des Partnereinkommens zählen; 100 € Partnereinkommen mindern die Rente um 30 €. -/
theorem partner_dreissig_vh :
    unterhaltsrenteZehntel
      { beispielRente with gruppe := .opferVerheiratet, einkommenLebensgefaehrte := 10000 } 2026 =
      some (10 * 231130 - 1000000 - 30000) := by decide

/-- § 11 Abs 5: Ein alleinstehendes Opfer ohne Opferrente und ohne Einkommen erhält 2026 den vollen Betrag der lit a
(1 670,40 €). -/
theorem alleinstehend_ohne_opferrente_ohne_einkommen :
    unterhaltsrenteZehntel { beispielRente with opferrente := false, einkommen := 0 } 2026 = some 1670400 := by decide

/-- Der Verweis ins Leere: Mit Einkommen gibt das Modell dem alleinstehenden Opfer ohne Opferrente keinen Betrag. Mit zwei
Partnern bekommt nur einer lit c; der andere Fall ist offen. -/
theorem alleinstehend_ohne_opferrente_mit_einkommen_offen :
    unterhaltsrenteZehntel { beispielRente with opferrente := false, einkommen := 1 } 2026 = none ∧
    unterhaltsrenteZehntel { beispielRente with gruppe := .opferVerheiratet, partnerBeziehtC := true } 2026 = none ∧
    unterhaltsrenteZehntel beispielRente 2014 = none := by decide

/-- § 11 Abs 2: Geboren am 15. März 1961, Zulage ab März 2026, nicht im Februar. Geboren am 1. März 1961: Februar 2026
offen. -/
theorem haft_zulage_65 :
    haftZulage ⟨1961, 3, 15⟩ true true 2026 2 = some 0 ∧ haftZulage ⟨1961, 3, 15⟩ true true 2026 3 = some 7290 ∧
    haftZulage ⟨1961, 3, 1⟩ true true 2026 2 = none ∧ haftZulage ⟨1961, 3, 1⟩ true true 2026 3 = some 7290 ∧
    haftZulage ⟨1961, 3, 1⟩ true true 2026 1 = some 0 ∧
    haftZulage ⟨1961, 3, 2⟩ true true 2026 2 = some 0 ∧ haftZulage ⟨1961, 3, 2⟩ true true 2026 3 = some 7290 ∧ haftZulage ⟨1961, 3, 1⟩ false true 2026 3 = some 0 := by decide

/-- § 11 Abs 10: ab Juli 2015; 2026 409,20 €. -/
theorem blinden_zulage :
    blindenZulage true 2015 6 = none ∧ blindenZulage true 2015 7 = some 27790 ∧ blindenZulage true 2026 1 = some 40920 ∧
    blindenZulage false 2026 1 = some 0 := by decide

/-- Monate außerhalb von 1 bis 12 sind unmögliche Eingaben. -/
theorem zulagen_monat_unmoeglich :
    haftZulage ⟨1961, 3, 15⟩ true true 2026 0 = none ∧ haftZulage ⟨1961, 3, 15⟩ true true 2026 13 = none ∧
    haftZulage ⟨1961, 3, 15⟩ false false 2026 13 = none ∧ haftZulage ⟨1961, 3, 15⟩ true true 2026 12 = some 7290 ∧
    blindenZulage true 2026 0 = none ∧ blindenZulage true 2026 13 = none ∧ blindenZulage false 2026 0 = none ∧
    blindenZulage true 2026 12 = some 40920 := by decide

/-- § 11 Abs 11: Bei gleichbleibendem Monatsbetrag sind es vierzehn Monatsbeträge. -/
theorem jahresbezug_vierzehn (b : Nat) : jahresbezug (fun _ => b) = 14 * b := by
  simp only [jahresbezug]; omega

example : jahresbezug (fun _ => 100000) = 1400000 := jahresbezug_vierzehn 100000

/-- § 11 Abs 6: Stichtag 1. Juli 2005, Waisen nur bis Ende des Jahres mit dem 24. Geburtstag, andere Angehörige nie. -/
theorem abs6_stichtag :
    abs6 ⟨2005, 6, 30⟩ .witwe ⟨1950, 5, 17⟩ none .ja .ja = none ∧
    abs6 ⟨2005, 7, 1⟩ .witwe ⟨1950, 5, 17⟩ none .ja .offen = some .ja ∧
    abs6 ⟨2024, 12, 31⟩ .kind ⟨2000, 5, 17⟩ none .ja .ja = some .ja ∧
    abs6 ⟨2024, 12, 31⟩ .kind ⟨2000, 5, 17⟩ none .ja .offen = some .offen ∧
    abs6 ⟨2025, 1, 1⟩ .kind ⟨2000, 5, 17⟩ none .ja .ja = some .nein ∧
    abs6 ⟨2026, 1, 1⟩ .eltern ⟨1950, 5, 17⟩ none .ja .ja = some .nein ∧
    abs6 ⟨2026, 1, 1⟩ .witwe ⟨1950, 5, 17⟩ none .offen .ja = some .offen := by
  decide

/-- § 15 Abs 1 lit c: Eine bis Ende 2026 erstreckte Berechtigung hält die Waisenrente bis dahin, danach nicht. -/
theorem abs6_erstreckt :
    abs6 ⟨2026, 12, 31⟩ .kind ⟨2000, 5, 17⟩ (some 2026) .ja .ja = some .ja ∧
    abs6 ⟨2027, 1, 1⟩ .kind ⟨2000, 5, 17⟩ (some 2026) .ja .ja = some .nein ∧
    abs6 ⟨2026, 1, 1⟩ .kind ⟨2000, 5, 17⟩ (some 2026) .ja .offen = some .offen := by decide

/-- § 11 Abs 6: Lebensgefährten brauchen beide Voraussetzungen; am Jahresanfang nach dem 24. Geburtstag eines am 1. Jänner
Geborenen ist offen. -/
theorem abs6_lebensgefaehrte_und_jaennerkind :
    abs6 ⟨2026, 1, 1⟩ .lebensgefaehrte ⟨1950, 5, 17⟩ none .ja .ja = some .ja ∧
    abs6 ⟨2026, 1, 1⟩ .lebensgefaehrte ⟨1950, 5, 17⟩ none .ja .nein = some .nein ∧
    abs6 ⟨2026, 1, 1⟩ .lebensgefaehrte ⟨1950, 5, 17⟩ none .nein .ja = some .nein ∧
    abs6 ⟨2024, 1, 1⟩ .kind ⟨2000, 1, 1⟩ none .ja .ja = some .offen ∧
    abs6 ⟨2024, 1, 1⟩ .kind ⟨2000, 1, 1⟩ none .nein .ja = some .nein ∧
    abs6 ⟨2024, 1, 1⟩ .kind ⟨2000, 1, 1⟩ none .ja .nein = some .nein := by decide

/-- § 12a: 2026 volles Sterbegeld 1 828,00 €; 500 € sonstige Leistungen werden voll, 1 000 € nur bis 732,30 € angerechnet. -/
theorem sterbegeld_2026 :
    sterbegeld 0 2026 = some 182800 ∧ sterbegeld 50000 2026 = some 132800 ∧ sterbegeld 100000 2026 = some 109570 ∧
    sterbegeld 0 2001 = none := by decide

/-- Für jedes Jahr mit Betrag bleibt vom vollen Sterbegeld mindestens das volle abzüglich des Deckels. -/
theorem sterbegeld_mindestens (sonstige jahr voll deckel : Nat) (h : sterbegeldJahr jahr = some (voll, deckel)) :
    ∃ b, sterbegeld sonstige jahr = some b ∧ voll - deckel ≤ b ∧ b ≤ voll := by
  refine ⟨voll - min sonstige deckel, by simp [sterbegeld, h], ?_, Nat.sub_le _ _⟩
  omega

example : ∃ b, sterbegeld 1000000 2026 = some b ∧ 182800 - 73230 ≤ b ∧ b ≤ 182800 :=
  sterbegeld_mindestens 1000000 2026 182800 73230 rfl

/-- § 12a Abs 1: Opferausweis nur mit Einkommen unter der Unterhaltsrente (strikt). -/
theorem sterbegeld_anspruch_grenze :
    sterbegeldAnspruch false true false 167039 2026 = some true ∧ sterbegeldAnspruch false true false 167040 2026 = some false ∧
    sterbegeldAnspruch false true true 200000 2026 = some true ∧ sterbegeldAnspruch false false false 0 2026 = some false ∧
    sterbegeldAnspruch true false false 999999 2026 = some true := by decide

/-- § 12a Abs 2: Reihenfolge des Restes und die offene Lage bei einem Ehegatten außerhalb der Gemeinschaft. -/
theorem rest_reihenfolge :
    restEmpfaenger (some true) (some true) (some true) (some true) = some .ehegatte ∧
    restEmpfaenger none (some true) (some true) none = some .lebensgefaehrte ∧
    restEmpfaenger none none (some true) (some true) = some .kinder ∧
    restEmpfaenger none none none (some true) = some .eltern ∧
    restEmpfaenger none none none none = some .niemand ∧
    restEmpfaenger (some false) none (some true) none = none ∧
    restEmpfaenger (some false) none none none = some .niemand := by decide

/-- § 11 Abs 12: Lit a mit dem Einkommen eines Lebensgefährten ist eine widersprüchliche Eingabe. -/
theorem lit_a_mit_partner :
    unterhaltsrenteZehntel { beispielRente with einkommenLebensgefaehrte := 1 } 2026 = none := by decide

end AustrianLawLean.OFG.Rentenfuersorge
