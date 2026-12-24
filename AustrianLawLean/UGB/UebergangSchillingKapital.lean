import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.GmbHG.Uebergang1998

/-!
# Grund- und Stammkapital in Schilling (Art. 10 §§ 3 bis 6 UGB, 1. Euro-Justiz-Begleitgesetz)

Vor der Einführung des Euro lauteten Grundkapital (AG) und Stammkapital (GmbH) auf Schilling. Art. 10 §§ 3 bis 6 des 1. Euro-Justiz-Begleitgesetzes (BGBl. I Nr. 125/1998) unterscheiden vier Gruppen nach Gesellschaftsform und Tag der Anmeldung und Eintragung. Das Modul rechnet, welche Gruppe gilt, ob Schilling weiter zulässig ist, welche Beträge bis zur Anpassung gelten und welche Eintragung das Firmenbuchgericht wann nur nach der Anpassung vornimmt. Die Regeln für die GmbH (§§ 5 und 6) stehen wortgleich beim GmbHG; gerechnet werden sie dort (`GmbHG.Uebergang1998`), hier werden sie benützt. Gilt ab dem 1. Jänner 1999.

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): Art. 10 § 3 (`NOR40161189`), Art. 10 § 4 (`NOR40161194`), Art. 10 § 5 (`NOR40161195`), Art. 10 § 6 (`NOR40161198`).

Zitate:
* **Art. 10 § 3 UGB (BGBl. I Nr. 125/1998):**
  * Art 10 § 3 Satz 1: „Für vor dem 1. Jänner 1999 bereits eingetragene oder zur Eintragung in das Firmenbuch angemeldete Aktiengesellschaften gilt folgendes:“
  * Art 10 § 3 Z 1: „Grundkapital und Aktien dürfen weiterhin auf einen in Schilling bestimmten Nennbetrag lauten.“
  * Art 10 § 3 Z 2 Satz 1: „Die in den §§ 7, 8, 86, 211 und 225c AktG sowie in den §§ 242, 244, 245, 270 und 271 HGB angeführten Beträge sind in der bisher geltenden Fassung bis zur“
  * Art 10 § 3 Z 2 lit a: „Anpassung der Aktiennennbeträge an die mit Inkrafttreten dieses Bundesgesetzes geltenden Nennbeträge oder“
  * Art 10 § 3 Z 2 lit b: „Umstellung der Nennbetragsaktien auf Stückaktien weiter anzuwenden.“
  * Art 10 § 3 Z 3: „Beschlüsse über die Erhöhung oder Herabsetzung des Grundkapitals sind nach dem 31. Dezember 2001 vom Gericht nur dann in das Firmenbuch einzutragen, wenn die Satzung an die mit Inkrafttreten dieses Bundesgesetzes geltenden Bestimmungen angepaßt ist oder gleichzeitig angepaßt wird.“
  * Art 10 § 3 Z 4: „Werden bis 31. Dezember 2000 die Aktiennennbeträge an die mit Inkrafttreten dieses Bundesgesetzes geltenden Nennbeträge angepaßt oder die Nennbetragsaktien auf Stückaktien umgestellt und ergibt sich daraus eine Veränderung der gesetzlich zulässigen Zahl der Aufsichtsratsmitglieder, so kann die Zahl der Aufsichtsratsmitglieder bis längstens 31. Dezember 2001 beibehalten werden.“
* **Art. 10 § 4 UGB (BGBl. I Nr. 125/1998):**
  * Art 10 § 4 Satz 1: „Für nach dem 31. Dezember 1998 zur Eintragung angemeldete und spätestens zum 31. Dezember 2001 in das Firmenbuch eingetragene Aktiengesellschaften, deren Grundkapital in Nennbetragsaktien zerlegt ist, gilt folgendes:“
  * Art 10 § 4 Z 1: „Grundkapital und Aktien dürfen weiterhin auf einen in Schilling bestimmten Nennbetrag lauten.“
  * Art 10 § 4 Z 2 Satz 1: „Die in den §§ 7, 8, 86, 211 und 225c AktG sowie in den §§ 242, 244, 245, 270 und 271 HGB angeführten Beträge sind in der bisher geltenden Fassung bis zur“
  * Art 10 § 4 Z 2 lit a: „Anpassung der Aktiennennbeträge an die mit Inkrafttreten dieses Bundesgesetzes geltenden Nennbeträge oder“
  * Art 10 § 4 Z 2 lit b: „Umstellung der Nennbetragsaktien auf Stückaktien weiter anzuwenden.“
  * Art 10 § 4 Z 3 Satz 1: „Die Satzung ist bis spätestens 31. Dezember 2002 an die mit Inkrafttreten dieses Bundesgesetzes geltenden Bestimmungen anzupassen.“
  * Art 10 § 4 Z 3 Satz 2: „Nach Ablauf dieser Frist sind Eintragungen auf Grund von Anmeldungen in das Firmenbuch nur dann vom Gericht vorzunehmen, wenn die Satzung an die mit Inkrafttreten dieses Bundesgesetzes geltenden Bestimmungen angepaßt ist oder gleichzeitig angepaßt wird.“
  * Art 10 § 4 Z 3 Satz 3: „Beschlüsse über die Erhöhung oder Herabsetzung des Grundkapitals sind bereits nach dem 31. Dezember 2001 vom Gericht nur dann in das Firmenbuch einzutragen, wenn die Satzung an die mit Inkrafttreten dieses Bundesgesetzes geltenden Bestimmungen angepaßt ist oder gleichzeitig angepaßt wird.“
* **Art. 10 § 5 UGB (BGBl. I Nr. 125/1998):**
  * Art 10 § 5 Satz 1: „Für vor dem 1. Jänner 1999 bereits eingetragene oder zur Eintragung in das Firmenbuch angemeldete Gesellschaften mit beschränkter Haftung gilt folgendes:“
  * Art 10 § 5 Z 1: „Das Stammkapital und die Stammeinlagen dürfen weiterhin auf einen in Schilling bestimmten Betrag lauten.“
  * Art 10 § 5 Z 2: „Die in den §§ 6, 10, 29, 39, 45, 54, 58 und 89 GmbHG sowie die in den §§ 242, 244, 245, 270 und 271 HGB angeführten Beträge sind in der bisher geltenden Fassung bis zur Anpassung des Gesellschaftsvertrags an die mit Inkrafttreten dieses Bundesgesetzes geltenden Bestimmungen weiter anzuwenden.“
  * Art 10 § 5 Z 3: „Beschlüsse über die Erhöhung oder Herabsetzung des Stammkapitals sind nach dem 31. Dezember 2001 vom Gericht nur dann in das Firmenbuch einzutragen, wenn der Gesellschaftsvertrag an die mit Inkrafttreten dieses Bundesgesetzes geltenden Bestimmungen angepaßt ist oder gleichzeitig angepaßt wird (Art. I § 13 dieses Bundesgesetzes).“
* **Art. 10 § 6 UGB (BGBl. I Nr. 125/1998):**
  * Art 10 § 6 Satz 1: „Für nach dem 31. Dezember 1998 zur Eintragung angemeldete und spätestens zum 31. Dezember 2001 in das Firmenbuch eingetragene Gesellschaften mit beschränkter Haftung gilt folgendes:“
  * Art 10 § 6 Z 1: „Stammkapital und Stammeinlagen dürfen weiterhin auf einen in Schilling bestimmten Nennbetrag lauten.“
  * Art 10 § 6 Z 2: „Die §§ 6, 10, 39, 45, 54, 58 und 89 GmbHG sowie die §§ 242, 244, 245, 270 und 271 HGB in der Fassung dieses Bundesgesetzes sind mit der Maßgabe anzuwenden, daß die dort angeführten Beträge mit dem vom Rat der Europäischen Union gemäß Artikel 109 l Abs. 4 Satz 1 des EGVertrages unwiderruflich festgelegten Umrechnungskurs in Schilling umzurechnen sind.“
  * Art 10 § 6 Z 3: „Eine Änderung des Gesellschaftsvertrags ist nach dem 31. Dezember 2001 nur dann in das Firmenbuch einzutragen, wenn die im Gesellschaftsvertrag enthaltenen, auf Schilling lautenden Beträge durch auf Euro lautende Beträge ersetzt wurden oder gleichzeitig ersetzt werden, wobei die Rückrechnung der Schilling-Beträge auf Euro-Beträge auf jenen Euro-Betrag, von dem nach Z 2 ausgegangen worden ist, erfolgt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz. Norm ‚1. Euro-JuBeG‘: 7 Rechtssätze, ‚1. Euro-JuBeG §12‘: 3, ‚1. Euro-JuBeG §13‘: 4 (alle gelesen; die folgenden betreffen die Kapitalumstellung). Unter ‚UGB Art10‘, ‚HGB Art10‘, ‚1. Euro-JuBeG Art10‘ und zu den Suchworten ‚1. Euro-JuBeG Übergangsbestimmung Stammkapital Schilling‘ 0 Treffer. Die Volltextsuche ‚1. Euro-JuBeG‘ in Entscheidungstexten ergab 60 Treffer (gelesen nur 6Ob240/99h), ‚Grundkapital Schilling Umstellung Firmenbuch‘ 1 Treffer (dieser Beschluss). VfGH zu ‚1. Euro-JuBeG Stammkapital‘: 0; VwGH zu ‚Euro-JuBeG‘: 2 Rechtssätze zur Kapitalverkehrsteuer bei Stückaktien (2000/16/0761), nicht zu diesen Regeln.

* RS0112730 (OGH 6Ob240/99h, 6Ob250/00h, 6Ob17/06b; ECLI:AT:OGH0002:1999:RS0112730): »Für vor dem 1.1.1999 gegründete Kapitalgesellschaft besteht kein direkter Zwang zur Umstellung ihres Grundkapitals oder Stammkapitals auf den Euro. Es gelten die bisherigen Bestimmungen.« Für Kapitalmaßnahmen ab 1. Jänner 2002 verlangt derselbe Rechtssatz die Umstellung auf Euro (bezieht sich auf §§ 3 und 5).
* RS0112795 (OGH 6Ob240/99h; ECLI:AT:OGH0002:1999:RS0112795): »Die §§ 12 und 13 1. Euro-JuBeG derogieren nicht die zwingenden, zum Zwecke des Gläubigerschutzes getroffenen Regelungen der §§ 54 ff GmbHG.« Eine über eine bloße Rundungsdifferenz hinausgehende Herabsetzung braucht das Aufgebotsverfahren.
* RS0121387 (OGH 6Ob244/06k; ECLI:AT:OGH0002:2006:RS0121387): »Aus dem Fehlen einer Umstellungspflicht für unveränderte alte Eintragungen sind keine Rückschlüsse auf die Zulässigkeit der Weiterverwendung einer früheren Währungseinheit nach Einführung des Euro als gesetzlichen Zahlungsmittels bei Neueintragungen zu ziehen.« Er betrifft Eintragungen bei Personenhandelsgesellschaften (§ 175 HGB), nicht das Kapital einer AG oder GmbH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚angepaßt‘ (Z 3):** §§ 3 bis 5 verlangen die Anpassung an die neuen Bestimmungen, § 6 nur, dass die Schillingbeträge im Gesellschaftsvertrag durch Eurobeträge ersetzt sind. Ob die Satzung oder der Vertrag das erfüllt, ist eine Wertung.
* **§ 4 Z 3, Sätze 1 bis 3:** Satz 1 setzt eine Frist bis 31. Dezember 2002, Satz 2 sperrt danach jede Eintragung auf Grund einer Anmeldung, Satz 3 Kapitalbeschlüsse schon ab 2002. Was mit einer Gesellschaft geschieht, die nicht anpasst und nichts anmeldet, sagt § 4 nicht.
* **Zeitpunkt der Anpassung oder Umstellung (§ 3 Z 2, § 4 Z 2):** Der Text nennt nicht, wann die Anpassung wirkt; das Modell nimmt den Tag, an dem sie wirksam wurde, als Eingabe.
* **§ 29 GmbHG** steht in § 5 Z 2, nicht in § 6 Z 2.

## Befunde

* **Vier Gruppen (`fall_grenzen`):** AG vor dem 1. Jänner 1999 angemeldet oder eingetragen: § 3; GmbH: § 5. Danach angemeldet und bis 31. Dezember 2001 eingetragen: AG mit Nennbetragsaktien § 4, GmbH § 6. Sonst sagen §§ 3 bis 6 nichts.
* **Schilling (`schilling_faelle`):** Alle vier Gruppen dürfen weiter auf Schilling lauten, ohne Endtag.
* **Beträge (`betraegeAG_grenzen`, `betraegeGmbH_grenzen`):** Bis zur Anpassung gelten für §§ 3 bis 5 die bisherigen Beträge; für § 6 die neuen Eurobeträge in Schilling umgerechnet.
* **Eintragungssperre (`eintragung_p3_p5`, `eintragung_p4_p6`):** Maßgebend ist der Tag der Eintragung, nicht der des Beschlusses. Kapitalbeschlüsse ab 1. Jänner 2002 nur mit Anpassung; § 4 sperrt ab 1. Jänner 2003 jede Eintragung auf Anmeldung; § 6 jede Änderung des Gesellschaftsvertrags ab 2002, aber keine sonstige Anmeldung.
* **Aufsichtsrat (`aufsichtsrat_grenzen`):** Nur für § 3 und nur bei Umstellung bis Ende 2000; die alte Zahl kann bis längstens 31. Dezember 2001 bleiben.
* **Verhältnis zum GmbHG (`eintragung_wie_gmbhg`):** Die Regeln zu §§ 5 und 6 sind dieselben wie beim GmbHG.

**Annahmen:**

* Kodierung: ‚dürfen‘ = `besteht`; fehlende notwendige Bedingung einer Eintragung = `ausgeschlossen`; der Text schweigt = ‚nicht geregelt‘.
* Tage vor 2000: verglichen wird nur kalendarisch; die einzige Frist (31. Dezember 2002) ist ein fester Kalendertag.
* Die Umrechnung selbst (§ 6 Z 2) und die Rückrechnung (§ 6 Z 3, zweiter Halbsatz) rechnet `GmbHG.Uebergang1998` mit dem Kurs 13,7603 als Annahme; für die AG nennt Art. 10 keine Umrechnung.
* Ob eine AG nach § 3 auf Nennbetrags- oder Stückaktien lautet, ist für § 3 unerheblich; § 4 nennt Nennbetragsaktien.

## Nicht modelliert

Die Umstellung nach Art. I §§ 12 und 13 des 1. Euro-Justiz-Begleitgesetzes (Umrechnung je Stammeinlage, gleichbleibende Verhältnisse) und die Verfahren der §§ 54 ff GmbHG sind nicht Gegenstand dieser Artikel.

## Mutationstest

104 gültige Mutanten, 103 getötet. Der Überlebende (`schillingA10 .p5` durch `.p6`) ist gleichwertig, beide Fälle liefern dasselbe. Die Arme von `schilling` sind zusätzlich von Hand verändert worden (zwei Mutanten, getötet).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 10 §§ 3 bis 6 UGB (Kapital in Schilling), OGH 6Ob240/99h | `fall_grenzen`, `eintragung_p3_p5`, `eintragung_p4_p6`, `anpassungsfrist_grenzen`, `eintragung_wie_gmbhg`

namespace AustrianLawLean.UGB.UebergangSchillingKapital

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.GmbHG.Uebergang1998 (BetraegeA10 BestimmungA10)

/-! ## Die vier Fälle (§§ 3 bis 6, Satz 1) -/

/-- Die Gesellschaftsform; bei der Aktiengesellschaft, ob das Grundkapital in Nennbetragsaktien zerlegt ist (§ 4 Satz 1). -/
inductive Form where
  /-- Aktiengesellschaft; `nennbetragsaktien`: das Grundkapital ist in Nennbetragsaktien zerlegt. -/
  | ag (nennbetragsaktien : Bool)
  /-- Gesellschaft mit beschränkter Haftung. -/
  | gmbh
  deriving DecidableEq, Repr

/-- Welcher der §§ 3 bis 6 die Gesellschaft erfasst. -/
inductive Fall where
  /-- § 3: Aktiengesellschaft, vor dem 1. Jänner 1999 eingetragen oder angemeldet. -/
  | p3
  /-- § 4: Aktiengesellschaft mit Nennbetragsaktien, nach dem 31. Dezember 1998 angemeldet und spätestens am 31. Dezember 2001 eingetragen. -/
  | p4
  /-- § 5: GmbH, vor dem 1. Jänner 1999 eingetragen oder angemeldet. -/
  | p5
  /-- § 6: GmbH, nach dem 31. Dezember 1998 angemeldet und spätestens am 31. Dezember 2001 eingetragen. -/
  | p6
  /-- Keiner der §§ 3 bis 6. -/
  | keiner
  deriving DecidableEq, Repr

/-- **Art 10 §§ 3 bis 6 Satz 1:** Der Fall der Gesellschaft aus Form, Tag der Anmeldung zum Firmenbuch und Tag der Eintragung (`none`: nicht eingetragen). Die Stichtage sind dieselben wie in `GmbHG.Uebergang1998` (`erfasstA10p5`, `erfasstA10p6`); die §§ 3 und 4 verlangen dasselbe für Aktiengesellschaften, § 4 zusätzlich Nennbetragsaktien. Eine Eintragung vor der Anmeldung ist unmöglich (`none`).
    * @key art10p3/t1/satz1
    * @key art10p4/t1/satz1
    * @key art10p5/t1/satz1
    * @key art10p6/t1/satz1 -/
def fall (f : Form) (anmeldung : KalenderTag) (eintragung : Option KalenderTag) : Option Fall :=
  match GmbHG.Uebergang1998.gruppeA10 anmeldung eintragung with
  | none => none
  | some .p5 => some (match f with | .ag _ => .p3 | .gmbh => .p5)
  | some .p6 => some (match f with | .ag true => .p4 | .ag false => .keiner | .gmbh => .p6)
  | some .keine => some .keiner

/-! ## Schilling (Z 1) -/

/-- **Art 10 §§ 3 bis 6 Z 1:** Darf das Kapital (Grundkapital und Aktien bzw. Stammkapital und Stammeinlagen) weiterhin auf einen in Schilling bestimmten Betrag lauten? In allen vier Fällen `besteht` die Befugnis ohne Endtag (‚dürfen weiterhin‘); in anderen Fällen sagt Art 10 nichts.
    * @key art10p3/z1
    * @key art10p4/z1
    * @key art10p5/z1
    * @key art10p6/z1 -/
def schilling : Fall → Ausgang
  | .p3 | .p4 => .besteht
  | .p5 => GmbHG.Uebergang1998.schillingA10 .p5
  | .p6 => GmbHG.Uebergang1998.schillingA10 .p6
  | .keiner => .nichtGeregelt

/-! ## Beträge bis zur Anpassung (Z 2) -/

/-- Eine Bestimmung, deren Beträge § 3 Z 2 oder § 4 Z 2 nennt, oder eine andere. -/
inductive BestimmungAG where
  | aktg7 | aktg8 | aktg86 | aktg211 | aktg225c
  | hgb242 | hgb244 | hgb245 | hgb270 | hgb271
  /-- Eine Bestimmung, die die Ziffer nicht nennt. -/
  | andere
  deriving DecidableEq, Repr

/-- **Art 10 § 3 Z 2 und § 4 Z 2:** Nennt die Ziffer die Bestimmung? §§ 7, 8, 86, 211 und 225c AktG, §§ 242, 244, 245, 270 und 271 HGB.
    * @key art10p3/z2/satz1
    * @key art10p4/z2/satz1 -/
def genanntAG : BestimmungAG → Bool
  | .andere => false
  | _ => true

/-- **Art 10 § 3 Z 2 und § 4 Z 2:** Welche Beträge der Bestimmung `b` gelten am Tag `tag` für eine Aktiengesellschaft im Fall § 3 oder § 4? Die bisher geltende Fassung ‚bis zur‘ Anpassung der Aktiennennbeträge (lit a) oder Umstellung auf Stückaktien (lit b); `anpassung` ist der Tag der zuerst wirksamen der beiden (`none`: keine; der Text knüpft an Anpassung oder Umstellung und nennt nicht, wann sie wirkt: Eingabe). Danach, für nicht genannte Bestimmungen, für die anderen Fälle und vor dem Inkrafttreten am 1. Jänner 1999 sagt Z 2 nichts.
    * @key art10p3/z2/lita
    * @key art10p3/z2/litb
    * @key art10p4/z2/lita
    * @key art10p4/z2/litb
    * @key art10p3/z2/satz1
    * @key art10p4/z2/satz1 -/
def betraegeAG (f : Fall) (b : BestimmungAG) (anpassung : Option KalenderTag) (tag : KalenderTag) : BetraegeA10 :=
  if (f = .p3 ∨ f = .p4) ∧ genanntAG b = true ∧ Datum.lt ⟨1998, 12, 31⟩ tag.val = true ∧
      GmbHG.Uebergang1998.angepasstA10p5 anpassung tag = false then .bisherigeFassung
  else .ohneRegelA10

/-- **Art 10 § 5 Z 2 und § 6 Z 2:** Welche Beträge der Bestimmung `b` gelten am Tag `tag` für eine GmbH im Fall § 5 oder § 6? Die Regel rechnet `GmbHG.Uebergang1998.betraegeA10` (wortgleiche Art 10 §§ 5 und 6 GmbHG); vor dem Inkrafttreten am 1. Jänner 1999 und für die anderen Fälle sagt Art 10 nichts.
    * @key art10p5/z2
    * @key art10p6/z2 -/
def betraegeGmbH (f : Fall) (b : BestimmungA10) (anpassung : Option KalenderTag) (tag : KalenderTag) : BetraegeA10 :=
  if Datum.lt ⟨1998, 12, 31⟩ tag.val = false then .ohneRegelA10
  else match f with
    | .p5 => GmbHG.Uebergang1998.betraegeA10 .p5 b anpassung tag
    | .p6 => GmbHG.Uebergang1998.betraegeA10 .p6 b anpassung tag
    | _ => .ohneRegelA10

/-! ## Sperre der Eintragung (Z 3) und Frist zur Anpassung (§ 4 Z 3) -/

/-- Was das Gericht eintragen soll. -/
inductive Eintragung where
  /-- Ein Beschluss über die Erhöhung oder Herabsetzung des Grund- oder Stammkapitals. -/
  | kapitalbeschluss
  /-- Eine andere Änderung der Satzung oder des Gesellschaftsvertrags. -/
  | vertragsaenderung
  /-- Eine andere Eintragung auf Grund einer Anmeldung (etwa ein neuer Geschäftsführer). -/
  | andereAnmeldung
  deriving DecidableEq, Repr

/-- **Art 10 §§ 3 bis 6 Z 3:** Darf das Gericht die Eintragung `e` am Tag `tag` vornehmen, wenn die Voraussetzung `angepasst` (Wertung; bei § 6: die Schillingbeträge sind durch Eurobeträge ersetzt oder werden gleichzeitig ersetzt) erfüllt ist oder nicht? Maßgebend ist der Tag der Eintragung, nicht der des Beschlusses (‚sind … einzutragen‘). Alle Sperren sind notwendige Bedingungen: fehlt die Voraussetzung, `ausgeschlossen`, sonst ‚nicht geregelt‘ (die übrigen Voraussetzungen der Eintragung nennt Art 10 nicht).
    * § 3 Z 3: Kapitalbeschlüsse nach dem 31. Dezember 2001.
    * § 4 Z 3 Satz 3: Kapitalbeschlüsse ebenfalls ‚bereits nach dem 31. Dezember 2001‘; Satz 2: jede Eintragung auf Grund einer Anmeldung nach Ablauf der Frist bis 31. Dezember 2002.
    * § 5 Z 3: Kapitalbeschlüsse nach dem 31. Dezember 2001 (`GmbHG.Uebergang1998.eintragungA10p5`).
    * § 6 Z 3: jede Änderung des Gesellschaftsvertrags (auch Kapitalbeschlüsse) nach dem 31. Dezember 2001 (`GmbHG.Uebergang1998.eintragungA10p6`).
    * @key art10p3/z3
    * @key art10p4/z3/satz2
    * @key art10p4/z3/satz3
    * @key art10p5/z3
    * @key art10p6/z3 -/
def eintragung (f : Fall) (e : Eintragung) (tag : KalenderTag) (angepasst : Wertung) : Ausgang :=
  match f with
  | .p3 =>
    if e = .kapitalbeschluss ∧ Datum.lt ⟨2001, 12, 31⟩ tag.val = true then notwendigeBedingung angepasst
    else .nichtGeregelt
  | .p4 =>
    if (e = .kapitalbeschluss ∧ Datum.lt ⟨2001, 12, 31⟩ tag.val = true) ∨ Datum.lt ⟨2002, 12, 31⟩ tag.val = true then
      notwendigeBedingung angepasst
    else .nichtGeregelt
  | .p5 => GmbHG.Uebergang1998.eintragungA10p5 .p5
      (match e with | .kapitalbeschluss => .erhoehung | _ => .andereAenderung) tag angepasst
  | .p6 =>
    match e with
    | .andereAnmeldung => .nichtGeregelt
    | _ => GmbHG.Uebergang1998.eintragungA10p6 .p6 tag angepasst
  | .keiner => .nichtGeregelt

/-- Wie es um die Pflicht zur Anpassung der Satzung steht. -/
inductive Anpassungsfrist where
  /-- Die Satzung wurde bis 31. Dezember 2002 angepasst. -/
  | erfuellt
  /-- Die Frist läuft noch (Tag der Betrachtung bis 31. Dezember 2002, noch nicht angepasst). -/
  | laeuft
  /-- Die Frist ist abgelaufen, ohne dass bis zu ihr angepasst wurde. -/
  | versaeumt
  /-- § 4 Z 3 Satz 1 erfasst die Gesellschaft nicht. -/
  | keinePflicht
  deriving DecidableEq, Repr

/-- **Art 10 § 4 Z 3 Satz 1:** ‚Die Satzung ist bis spätestens 31. Dezember 2002 … anzupassen.‘ Nur für den Fall § 4. `anpassung`: Tag, an dem die Satzung angepasst war (`none`: nicht angepasst); der letzte Tag der Frist zählt mit, die Frist ist ein fester Kalendertag (Dienstag).
    * @key art10p4/z3/satz1 -/
def anpassungsfrist (f : Fall) (anpassung : Option KalenderTag) (tag : KalenderTag) : Anpassungsfrist :=
  if f ≠ .p4 then .keinePflicht
  else match anpassung with
    | some a => if Datum.lt ⟨2002, 12, 31⟩ a.val = false then .erfuellt
                else if Datum.lt ⟨2002, 12, 31⟩ tag.val then .versaeumt else .laeuft
    | none => if Datum.lt ⟨2002, 12, 31⟩ tag.val then .versaeumt else .laeuft

/-! ## Aufsichtsrat nach § 3 Z 4 -/

/-- **Art 10 § 3 Z 4:** Darf am Tag `tag` die bisherige Zahl der Aufsichtsratsmitglieder beibehalten werden? Voraussetzungen: Fall § 3; die Aktiennennbeträge wurden bis 31. Dezember 2000 angepasst oder die Nennbetragsaktien auf Stückaktien umgestellt (`umstellung`: dieser Tag, `none`: keines); daraus ergibt sich eine Veränderung der gesetzlich zulässigen Zahl (`aendertZahl`). Dann `besteht` bis 31. Dezember 2001 (‚bis längstens‘), danach `ausgeschlossen`. Fehlt eine Voraussetzung, sagt Z 4 nichts.
    * @key art10p3/z4 -/
def aufsichtsratBeibehalten (f : Fall) (umstellung : Option KalenderTag) (aendertZahl : Bool) (tag : KalenderTag) : Ausgang :=
  match umstellung with
  | none => .nichtGeregelt
  | some u =>
    if f = .p3 ∧ aendertZahl = true ∧ Datum.lt ⟨2000, 12, 31⟩ u.val = false ∧ Datum.lt tag.val u.val = false then
      if Datum.lt ⟨2001, 12, 31⟩ tag.val then .ausgeschlossen else .besteht
    else .nichtGeregelt

/-! ## Sätze -/

/-- **Die Fälle an den Grenztagen:** Angemeldet am 31. Dezember 1998: §§ 3 bzw. 5; am 1. Jänner 1999 angemeldet und am 31. Dezember 2001 eingetragen: §§ 4 bzw. 6 (die AG nur mit Nennbetragsaktien); am 1. Jänner 2002 eingetragen: keiner; Eintragung vor der Anmeldung: unmöglich. -/
theorem fall_grenzen :
    fall (.ag true) (kt 1998 12 31) none = some .p3 ∧ fall .gmbh (kt 1998 12 31) none = some .p5 ∧
    fall (.ag false) (kt 1998 12 31) none = some .p3 ∧
    fall (.ag true) (kt 1999 1 1) (some (kt 2001 12 31)) = some .p4 ∧
    fall (.ag false) (kt 1999 1 1) (some (kt 2001 12 31)) = some .keiner ∧
    fall .gmbh (kt 1999 1 1) (some (kt 2001 12 31)) = some .p6 ∧
    fall .gmbh (kt 1999 1 1) (some (kt 2002 1 1)) = some .keiner ∧
    fall (.ag true) (kt 1999 1 1) none = some .keiner ∧
    fall .gmbh (kt 1999 3 1) (some (kt 1999 2 1)) = none := by decide

/-- **Schilling:** In den vier Fällen erlaubt, sonst nicht geregelt. -/
theorem schilling_faelle :
    schilling .p3 = .besteht ∧ schilling .p4 = .besteht ∧ schilling .p5 = .besteht ∧ schilling .p6 = .besteht ∧
    schilling .keiner = .nichtGeregelt := by decide

/-- **Z 2 der Aktiengesellschaft:** Bis zum Tag vor der Anpassung die bisherige Fassung, am Tag der Anpassung nicht mehr; vor dem 1. Jänner 1999, für andere Bestimmungen und für die GmbH-Fälle keine Regel; für die fünf Bestimmungen des AktG und die fünf des HGB gleich. -/
theorem betraegeAG_grenzen :
    betraegeAG .p3 .aktg7 (some (kt 2002 3 15)) (kt 2002 3 14) = .bisherigeFassung ∧
    betraegeAG .p3 .aktg7 (some (kt 2002 3 15)) (kt 2002 3 15) = .ohneRegelA10 ∧
    betraegeAG .p4 .hgb271 none (kt 2026 12 24) = .bisherigeFassung ∧
    betraegeAG .p4 .aktg8 none (kt 1999 1 1) = .bisherigeFassung ∧
    betraegeAG .p4 .aktg8 none (kt 1998 12 31) = .ohneRegelA10 ∧
    betraegeAG .p4 .andere none (kt 2000 1 1) = .ohneRegelA10 ∧
    betraegeAG .p5 .aktg7 none (kt 2000 1 1) = .ohneRegelA10 := by decide

/-- **Z 2 der GmbH:** § 5 bis zur Anpassung die bisherige Fassung, § 6 die umgerechneten Beträge; vor 1999 und in anderen Fällen keine Regel. -/
theorem betraegeGmbH_grenzen :
    betraegeGmbH .p5 .gmbhg6 none (kt 2000 6 1) = .bisherigeFassung ∧
    betraegeGmbH .p5 .gmbhg29 (some (kt 2000 6 1)) (kt 2000 6 1) = .ohneRegelA10 ∧
    betraegeGmbH .p6 .gmbhg6 none (kt 2000 6 1) = .umgerechnet ∧
    betraegeGmbH .p6 .gmbhg29 none (kt 2000 6 1) = .ohneRegelA10 ∧
    betraegeGmbH .p5 .gmbhg6 none (kt 1998 12 31) = .ohneRegelA10 ∧
    betraegeGmbH .p5 .gmbhg6 none (kt 1999 1 1) = .bisherigeFassung ∧
    betraegeGmbH .p3 .gmbhg6 none (kt 2000 6 1) = .ohneRegelA10 := by decide

/-- **Sperre, § 3 und § 5:** Kapitalbeschluss: am 31. Dezember 2001 nicht gesperrt, am 1. Jänner 2002 ohne Anpassung `ausgeschlossen`, mit Anpassung oder offener Lage nicht mehr gesperrt bzw. offen; andere Eintragungen erfasst weder § 3 Z 3 noch § 5 Z 3. -/
theorem eintragung_p3_p5 :
    eintragung .p3 .kapitalbeschluss (kt 2001 12 31) .nein = .nichtGeregelt ∧
    eintragung .p3 .kapitalbeschluss (kt 2002 1 1) .nein = .ausgeschlossen ∧
    eintragung .p3 .kapitalbeschluss (kt 2002 1 1) .ja = .nichtGeregelt ∧
    eintragung .p3 .kapitalbeschluss (kt 2002 1 1) .offen = .offen ∧
    eintragung .p3 .vertragsaenderung (kt 2026 12 24) .nein = .nichtGeregelt ∧
    eintragung .p3 .andereAnmeldung (kt 2026 12 24) .nein = .nichtGeregelt ∧
    eintragung .p5 .kapitalbeschluss (kt 2001 12 31) .nein = .nichtGeregelt ∧
    eintragung .p5 .kapitalbeschluss (kt 2002 1 1) .nein = .ausgeschlossen ∧
    eintragung .p5 .vertragsaenderung (kt 2026 12 24) .nein = .nichtGeregelt ∧
    eintragung .p5 .andereAnmeldung (kt 2026 12 24) .nein = .nichtGeregelt := by decide

/-- **Sperre, § 4 und § 6:** § 4 sperrt Kapitalbeschlüsse ab 1. Jänner 2002, jede Eintragung ab 1. Jänner 2003; § 6 sperrt jede Vertragsänderung ab 1. Jänner 2002, andere Anmeldungen nicht. -/
theorem eintragung_p4_p6 :
    eintragung .p4 .kapitalbeschluss (kt 2001 12 31) .nein = .nichtGeregelt ∧
    eintragung .p4 .kapitalbeschluss (kt 2002 1 1) .nein = .ausgeschlossen ∧
    eintragung .p4 .vertragsaenderung (kt 2002 12 31) .nein = .nichtGeregelt ∧
    eintragung .p4 .vertragsaenderung (kt 2003 1 1) .nein = .ausgeschlossen ∧
    eintragung .p4 .andereAnmeldung (kt 2002 12 31) .nein = .nichtGeregelt ∧
    eintragung .p4 .andereAnmeldung (kt 2003 1 1) .nein = .ausgeschlossen ∧
    eintragung .p4 .andereAnmeldung (kt 2003 1 1) .ja = .nichtGeregelt ∧
    eintragung .p6 .vertragsaenderung (kt 2001 12 31) .nein = .nichtGeregelt ∧
    eintragung .p6 .vertragsaenderung (kt 2002 1 1) .nein = .ausgeschlossen ∧
    eintragung .p6 .kapitalbeschluss (kt 2002 1 1) .nein = .ausgeschlossen ∧
    eintragung .p6 .andereAnmeldung (kt 2026 12 24) .nein = .nichtGeregelt ∧
    eintragung .keiner .kapitalbeschluss (kt 2026 12 24) .nein = .nichtGeregelt := by decide

/-- **Frist des § 4 Z 3 Satz 1:** Am 31. Dezember 2002 läuft sie noch, angepasst an diesem Tag ist sie erfüllt; am 1. Jänner 2003 ist sie ohne Anpassung versäumt, auch wenn erst dann angepasst wird; § 3 hat keine solche Frist. -/
theorem anpassungsfrist_grenzen :
    anpassungsfrist .p4 (some (kt 2002 12 31)) (kt 2026 12 24) = .erfuellt ∧
    anpassungsfrist .p4 (some (kt 2003 1 1)) (kt 2026 12 24) = .versaeumt ∧
    anpassungsfrist .p4 (some (kt 2003 1 1)) (kt 2002 12 31) = .laeuft ∧
    anpassungsfrist .p4 none (kt 2002 12 31) = .laeuft ∧
    anpassungsfrist .p4 none (kt 2003 1 1) = .versaeumt ∧
    anpassungsfrist .p4 (some (kt 2003 2 1)) (kt 2003 1 1) = .versaeumt ∧
    anpassungsfrist .p3 none (kt 2003 1 1) = .keinePflicht := by decide

/-- **Aufsichtsrat, § 3 Z 4:** Umstellung bis 31. Dezember 2000: beibehalten bis 31. Dezember 2001; ab 1. Jänner 2001 umgestellt oder ohne Änderung der zulässigen Zahl oder ohne Umstellung: nicht geregelt. -/
theorem aufsichtsrat_grenzen :
    aufsichtsratBeibehalten .p3 (some (kt 2000 12 31)) true (kt 2001 12 31) = .besteht ∧
    aufsichtsratBeibehalten .p3 (some (kt 2000 12 31)) true (kt 2002 1 1) = .ausgeschlossen ∧
    aufsichtsratBeibehalten .p3 (some (kt 2001 1 1)) true (kt 2001 6 1) = .nichtGeregelt ∧
    aufsichtsratBeibehalten .p3 (some (kt 2000 12 31)) false (kt 2001 6 1) = .nichtGeregelt ∧
    aufsichtsratBeibehalten .p3 (some (kt 2000 6 1)) true (kt 2000 5 31) = .nichtGeregelt ∧
    aufsichtsratBeibehalten .p3 (some (kt 2000 6 1)) true (kt 2000 6 1) = .besteht ∧
    aufsichtsratBeibehalten .p3 none true (kt 2001 6 1) = .nichtGeregelt ∧
    aufsichtsratBeibehalten .p4 (some (kt 2000 6 1)) true (kt 2001 6 1) = .nichtGeregelt := by decide

/-- **Verhältnis zu `GmbHG.Uebergang1998`:** Für die GmbH-Fälle rechnet `eintragung` wie die Module zum GmbHG, weil die Art 10 §§ 5 und 6 dort wortgleich stehen; die Sätze widersprechen einander nicht. -/
theorem eintragung_wie_gmbhg (tag : KalenderTag) (angepasst : Wertung) :
    eintragung .p5 .kapitalbeschluss tag angepasst =
      GmbHG.Uebergang1998.eintragungA10p5 .p5 .erhoehung tag angepasst ∧
    eintragung .p6 .vertragsaenderung tag angepasst = GmbHG.Uebergang1998.eintragungA10p6 .p6 tag angepasst := by
  exact ⟨rfl, rfl⟩

end AustrianLawLean.UGB.UebergangSchillingKapital
