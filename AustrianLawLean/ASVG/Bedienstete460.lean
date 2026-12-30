import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bedienstete der Versicherungsträger: Sonderverträge, Pensionsbeitrag und Sicherungsbeitrag (§§ 460 bis 460f ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 460 (`NOR40270832`),
§ 460a (`NOR40270833`), § 460b (`NOR40163069`), § 460c (`NOR40211195`), § 460d (`NOR40218999`), § 460e (`NOR40250353`),
§ 460f (`NOR40254803`). Beträge in Cent, Sätze in Hundertstel Prozent.

Ergänzend gelesen und nicht als Bestimmung dieses Moduls beansprucht: die Schlussbestimmungen §§ 589 (`NOR40016628`)
und 684 (`NOR40163075`), § 718 (Teile) und § 30b (`NOR40259062`).

Zitate:
* **§ 460 Abs 1 Sätze 2 und 4 ASVG:** „In begründeten Fällen können im Dienstvertrag von den Dienstordnungen (§ 30b
  Abs. 1 Z 1) abweichende Vereinbarungen, ausgenommen solche über die Höhe einer Leitungszulage, getroffen werden.“
  „Dienstverträge mit solchen Vereinbarungen sind als Sonderverträge zu bezeichnen und nur dann gültig, wenn sie
  schriftlich abgeschlossen werden und der Dachverband vor dem Abschluß schriftlich zugestimmt hat.“
* **§ 460b Abs 1 Z 1 bis 3 ASVG** (Auszug): „zusätzlich zum Beitrag zur gesetzlichen Pensionsversicherung weitere 1,3%“,
  „für alle übrigen Bediensteten zusätzlich zum Beitrag zur gesetzlichen Pensionsversicherung weitere 2,3%“, „die Summe
  der Prozentsätze nach Z 1 lit. a“, „die Summe der Prozentsätze nach Z 1 lit. a zuzüglich 1,45 Prozentpunkten“.
* **§ 460c ASVG** (Auszug): „bis zur Höhe von 50% der monatlichen Höchstbeitragsgrundlage auf 3,3%,“ und „über 80% der
  monatlichen Höchstbeitragsgrundlage auf 9,0%.“
* **§ 684 Abs 3 ASVG** (Auszug): „an die Stelle der Prozentsätze von 50% und 80% die Prozentsätze von 35% und 70% sowie
  an die Stelle der Prozentsätze von 3,3%, 4,5% und 9,0% die Prozentsätze von 3,5%, 5,0% und 10% treten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026: Justiz unter §§ 460 bis 460f, VfGH unter §§ 460, 460b, 460c, VwGH unter §§ 460, 460c.
Unter den Paragraphen ohne hier genannten Treffer ist damit nichts gesagt. VwGH zu § 460 (fünf Rechtssätze) und VfGH
G 105/2025 (betrifft die Verfügbarkeit von Arzneimitteln, §§ 460 und 460a nur im Normenverzeichnis) sind nicht
eingeordnet.

* OGH RS0119176 (`ECLI:AT:OGH0002:2004:RS0119176`): Seit der Einführung des § 460 (1988) müssen die
  Formalvoraussetzungen eingehalten werden, wenn sich der Arbeitnehmer auf begünstigende Sondervereinbarungen berufen
  will, auch aus Betriebsübung.
* OGH 8 ObA 6/20w (gelesen): Die Zustimmung des Dachverbandes (früher Hauptverband) muss ausdrücklich erfolgen; fehlt sie,
  gibt es keinen Vertrauensschutz. Die Entscheidung gibt Satz 2 mit »(nur) in begründeten Fällen« wieder; so ist es hier
  gelesen.
* OGH RS0081722 (`ECLI:AT:OGH0002:1994:RS0081722`): Gegen die Zustimmungserfordernisse bestehen keine
  verfassungsrechtlichen Bedenken. 8 ObA 7/23x (gelesen) zitiert ihn zu einem Sondervertrag nach dem NÖ Gemeindebedienstetengesetz.
* OGH 9 ObA 103/03t (gelesen), RS0010692 (`ECLI:AT:OGH0002:2004:RS0010692`), RS0118911
  (`ECLI:AT:OGH0002:2004:RS0118911`): Der Sicherungsbeitrag nach § 460c ist zwingend und geht den Dienstordnungen vor; das
  Günstigkeitsprinzip bleibt nicht anwendbar. Die Kollektivvertragsparteien haben keine gleichwertige Regelung nach § 589
  Abs 2 getroffen; § 460c ist daher in Kraft. Die Entscheidung betrifft die Fassung von 2001 (ein Satz von 2,3 %).
* OGH RS0118711 (`ECLI:AT:OGH0002:2004:RS0118711`): keine verfassungsrechtlichen Bedenken gegen § 460b.
* VfGH G 213/02 (7. 10. 2002, `ECLI:AT:VFGH:2002:G213.2002`, gelesen): Individualantrag gegen § 460c und § 589 Abs 2
  zurückgewiesen (Umweg über die ordentlichen Gerichte zumutbar); in der Sache wurde nicht entschieden.

## Befunde

* **Sicherungsbeitrag in Stufen (`asvg_b19_stufen_grenzen`, `asvg_b19_stufen_ohne_kv_grenze`):** Er ist je Leistungsteil
  gestaffelt. Ohne kollektivvertragliche Pensionseinkommensgrenze sind die Schwellen 35 und 70 % der
  Höchstbeitragsgrundlage und die Sätze 3,5, 5 und 10 %.
* **Über der Höchstbeitragsgrundlage gilt der Satz nach lit a (`asvg_b19_ueber_hbg_niedriger`):** Wer nach lit b 2,3 %
  zusätzlich zahlt, hat auf den Bezugsteil über der Grenze einen um einen Prozentpunkt niedrigeren Gesamtsatz als darunter.

## Annahmen und Lesarten

* ‚Summe der Prozentsätze nach Z 1 lit. a‘ (§ 460b Abs 1 Z 2 und 3) ist der Beitragssatz der gesetzlichen
  Pensionsversicherung, den die Versicherten tragen (`Beitragsgrundlage.pvDn`, 10,25 %), plus 1,3 %. Die Gegenlesart (nur
  1,3 %) gäbe über der Grenze sehr viel weniger; dagegen spricht das Wort ‚Summe‘.
* Unter der Höchstbeitragsgrundlage rechnet `pensionsbeitrag` nur den zusätzlichen Satz; der Beitrag zur gesetzlichen
  Pensionsversicherung ist nicht enthalten. Darüber ist der genannte Satz der ganze Pensionsbeitrag.
* Die Grenze ist Eingabe (Höchstbeitragsgrundlage je Monat). Wie sie auf Urlaubszuschuss und Weihnachtsremuneration
  anzuwenden ist, sagt § 460b nicht.
* Die Monatsgrenze ist in den Beispielen das 30fache der täglichen Höchstbeitragsgrundlage (§ 45 Abs 1): 6 930 Euro
  2026, 7 410 Euro 2027.
* Der Zusatzbeitrag nach § 30b Abs 1 Z 1 ist in Richtlinien und Kollektivverträgen festgesetzt und hier nicht gerechnet;
  `sicherungsbeitrag` ist ohne ihn.
* Ob § 460 Abs 1 Satz 3 (Abschluss durch den Verwaltungsrat) die Gültigkeit berührt, sagt die Bestimmung nicht; schließt
  ein anderes Organ ab, ist das Ergebnis offen.
* Für Bedienstete, die am 31. Dezember 2019 eine Funktion nach § 460 Abs 3a hatten, gelten beim Entgelt nach § 718
  Abs 14 die Dienstordnungen (§ 36 Abs 3 DO.A, § 36 Abs 2 DO.B, nicht gelesen): `verschlechterungZulaessig` ist dann offen.
* § 460b Abs 1 Z 1 hat im RIS-Volltext eine lit a (1,3 %) und eine lit b (2,3 %). `tools/saetze.py` zeigt die beiden
  Literae nicht.

## Spannungen

* **Ob § 460 Abs 1 Satz 2 ein „nur“ enthält.** **Art:** Ergänzung. **Wortlaut:** abweichende Vereinbarungen ‚können‘ in
  begründeten Fällen getroffen werden. **Rechtsprechung:** 8 ObA 6/20w liest ‚(nur) in begründeten Fällen‘. **Modell:**
  Ohne begründeten Fall ist die Vereinbarung ungültig.

## Geltung

§§ 460b Abs 1 und 460c Satz 2 in der heutigen Gestalt gelten seit 1. Jänner 2015 (§ 684 Abs 1); davor rechnet das Modul
nichts. § 460 Abs 1 (Sonderverträge) seit 1. Jänner 1988 (RS0119176), davor offen. § 460a in der Fassung mit dem IFG seit
1. September 2025; davor offen. § 460 Abs 3a und 4a, § 460d Abs 3 und § 460e gelten laut RIS in diesen Fassungen ab
2020; frühere Fassungen sind nicht gelesen.

## Mutation

Vertauschte Konjunktionsglieder sind gleichwertig. In `pensionsbeitrag` und `sicherungsbeitrag` sind die Stufen durch die
Beispiele an beiden Seiten jeder Schwelle festgelegt.

## Nicht modelliert

* @nicht-modelliert 10008147/p684/abs1: Inkrafttreten mit 1. Jänner 2015; die Zeitgrenze rechnet das Modul selbst.
* @nicht-modelliert 10008147/p684/abs2: Außerkrafttreten des § 669 Abs 7 mit Ablauf 2014.
* @nicht-modelliert 10008147/p460/abs1/satz1: Grundsatz der privatrechtlichen Regelung unter Beachtung der §§ 460b und 460c.
* @nicht-modelliert 10008147/p460/abs1/satz5: Dienstpostenplan (Haushaltsvorgabe ohne Rechtsfolge für Einzelne).
* @nicht-modelliert 10008147/p460/abs1a: Ausbildungsverhältnisse für Turnusärzte (Ermächtigung, Dienstpostenplan).
* @nicht-modelliert 10008147/p460/abs3: Dienstaufsicht und einstweilige Enthebung nach den dienstrechtlichen Vorschriften.
* @nicht-modelliert 10008147/p460/abs5: Angelobung (Form, keine Rechtsfolge bei Unterlassung geregelt).
* @nicht-modelliert 10008147/p460b/abs1/satz1-3: Teile der Aufzählung der Dienstordnungen (die Stellentrennung am Punkt der Abkürzung).
* @nicht-modelliert 10008147/p460b/abs2: Beiträge zur Pensionskasse im kollektivvertraglichen Ausmaß; § 25 EStG nicht anzuwenden (Steuerrecht).
* @nicht-modelliert 10008147/p460c/s1: Zusatzbeitrag in der Höhe, die Richtlinien und Kollektivverträge festsetzen (kein Gesetzestext).
* @nicht-modelliert 10008147/p460d/abs1: Verwendung der Versicherungsnummer und Übermittlung an den Innenminister (Datenverarbeitung).
* @nicht-modelliert 10008147/p460d/abs3/satz2: Antrag mit Belegen beim Dachverband (Form).
* @nicht-modelliert 10008147/p460d/abs2/satz2: Vorkehrungen des Dachverbandes (Organisation).
* @nicht-modelliert 10008147/p460e/abs1: Ermächtigung zur Datenverarbeitung nach dem Maßstab der wesentlichen Voraussetzung.
* @nicht-modelliert 10008147/p460e/abs2/z1-5: Katalog der bereitzustellenden Daten.
* @nicht-modelliert 10008147/p460f: Datenübermittlung an den Sozialminister und ihr Katalog (Verwaltungsorganisation, keine Rechtsfolge für Einzelne).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 460 bis 460f ASVG, OGH RS0119176, RS0010692, VfGH G 213/02 | `asvg_b19_sondervertrag_formen`, `asvg_b19_stufen_grenzen`, `asvg_b19_stufen_ohne_kv_grenze`, `asvg_b19_ueber_hbg_niedriger`

namespace AustrianLawLean.ASVG.Bedienstete460

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Eine von der Dienstordnung abweichende Vereinbarung im Dienstvertrag. -/
structure Vereinbarung where
  abschluss : Datum
  schriftlich : Bool
  /-- Schriftliche, ausdrückliche Zustimmung des Dachverbandes vor dem Abschluss. -/
  dachverbandVorherSchriftlichZugestimmt : Bool
  begruendeterFall : Wertung
  /-- Abschluss durch den Verwaltungsrat (die Konferenz). -/
  verwaltungsratAbgeschlossen : Bool
  betrifftLeitungszulage : Bool
  /-- Ein Sondervertrag über die Leitungszulage, der am 31. Dezember 1993 schon bestand. -/
  leitungszulageBestandEnde1993 : Bool
  deriving DecidableEq, Repr

/-- § 460 Abs 1 Sätze 2 bis 4 und Abs 2: Sind die Erfordernisse erfüllt, die diese Sätze an den Sondervertrag
    stellen? `.ja` heißt nicht, dass der Vertrag gültig ist (Satz 4: „nur dann gültig, wenn“; andere Gründe der
    Ungültigkeit sind nicht geprüft), `.nein` heißt ungültig. Vor 1988 offen. Über die Höhe einer Leitungszulage ist
    nichts zu vereinbaren; ein am 31. Dezember 1993 schon bestehender Vertrag bleibt unberührt (ob er nach altem
    Recht gilt, ist offen). Das Bestandsmerkmal zählt nur bei Abschluss bis dahin; ein später abgeschlossener Vertrag
    kann Ende 1993 nicht bestanden haben.
    @key 10008147/p460/abs1/satz2
    @key 10008147/p460/abs1/satz3
    @key 10008147/p460/abs1/satz4
    @key 10008147/p460/abs2 -/
def sondervertragErfordernisse (v : Vereinbarung) : Wertung :=
  if v.abschluss.lt ⟨1988, 1, 1⟩ then .offen
  else if v.betrifftLeitungszulage then
    (if v.leitungszulageBestandEnde1993 && v.abschluss.lt ⟨1994, 1, 1⟩ then .offen else .nein)
  else if !v.schriftlich || !v.dachverbandVorherSchriftlichZugestimmt then .nein
  else und v.begruendeterFall (if v.verwaltungsratAbgeschlossen then .ja else .offen)

/-- Ein gültiger Sondervertrag zum Abwandeln in den Beispielen. -/
def beispielVertrag : Vereinbarung :=
  ⟨⟨2026, 3, 1⟩, true, true, .ja, true, false, false⟩

/-- **Ohne Schriftform, ohne vorherige Zustimmung des Dachverbandes oder ohne begründeten Fall ist die
    abweichende Vereinbarung ungültig**, mit allem sind nur diese Erfordernisse erfüllt; über eine Leitungszulage
    geht sie gar nicht. -/
theorem asvg_b19_sondervertrag_formen :
    sondervertragErfordernisse beispielVertrag = .ja ∧
    sondervertragErfordernisse { beispielVertrag with schriftlich := false } = .nein ∧
    sondervertragErfordernisse { beispielVertrag with dachverbandVorherSchriftlichZugestimmt := false } = .nein ∧
    sondervertragErfordernisse { beispielVertrag with begruendeterFall := .nein } = .nein ∧
    sondervertragErfordernisse { beispielVertrag with begruendeterFall := .offen } = .offen ∧
    sondervertragErfordernisse { beispielVertrag with verwaltungsratAbgeschlossen := false } = .offen ∧
    sondervertragErfordernisse { beispielVertrag with betrifftLeitungszulage := true } = .nein ∧
    sondervertragErfordernisse ⟨⟨1993, 12, 31⟩, true, true, .ja, true, true, true⟩ = .offen ∧
    sondervertragErfordernisse ⟨⟨1994, 1, 1⟩, true, true, .ja, true, true, true⟩ = .nein ∧
    sondervertragErfordernisse { beispielVertrag with abschluss := ⟨1988, 1, 1⟩ } = .ja ∧
    sondervertragErfordernisse { beispielVertrag with abschluss := ⟨1987, 12, 31⟩ } = .offen := by decide

/-- § 460 Abs 3a Satz 1: Entspricht die Bestellung diesem Satz (öffentliche Ausschreibung, fünf Jahre)? Dass die
    Stelle unter Abs 3a fällt, ist vorausgesetzt. Weitere Erfordernisse, etwa die Zustimmung nach Abs 4, sind damit
    nicht geprüft.
    @key 10008147/p460/abs3a/satz1 -/
def entsprichtAbs3a (oeffentlichAusgeschrieben : Bool) (jahre : Nat) : Bool :=
  oeffentlichAusgeschrieben && jahre == 5

/-- § 460 Abs 3a Satz 2: Eine Vereinbarung, die von Satz 1 abweicht (andere Dauer oder Verzicht auf die
    Ausschreibung), ist rechtsunwirksam; sonst sagt der Satz über die Vereinbarung nichts. Dass die Ausschreibung bloß
    unterblieben ist, ist keine Vereinbarung.
    @key 10008147/p460/abs3a/satz2 -/
def abweichendeVereinbarungUnwirksam (vereinbarteJahre : Nat) (ausschreibungAbbedungen : Bool) : Wertung :=
  if vereinbarteJahre != 5 || ausschreibungAbbedungen then .ja else .offen

theorem asvg_b19_fuenf_jahre :
    entsprichtAbs3a true 5 = true ∧ entsprichtAbs3a true 4 = false ∧
    entsprichtAbs3a true 6 = false ∧ entsprichtAbs3a false 5 = false ∧
    abweichendeVereinbarungUnwirksam 10 false = .ja ∧ abweichendeVereinbarungUnwirksam 4 false = .ja ∧
    abweichendeVereinbarungUnwirksam 5 true = .ja ∧ abweichendeVereinbarungUnwirksam 5 false = .offen := by decide

/-- § 460 Abs 3b: Nach Ablauf der Befristung darf ein Bediensteter, der mit einer Funktion nach Abs 3a betraut
    war, mit einem schlechter gestellten Dienstposten betraut werden; über andere Fälle sagt der Absatz nichts. Wer am
    31. Dezember 2019 mit einer solchen Funktion betraut war, für den gelten beim Entgelt abweichend die Regelungen der
    Dienstordnungen (§ 718 Abs 14): offen.
    @key 10008147/p460/abs3b -/
def verschlechterungZulaessig (hatteFunktionNach3a befristungAbgelaufen betrautAm31122019 : Bool) : Wertung :=
  if hatteFunktionNach3a && befristungAbgelaufen && !betrautAm31122019 then .ja else .offen

theorem asvg_b19_verschlechterung :
    verschlechterungZulaessig true true false = .ja ∧ verschlechterungZulaessig true true true = .offen ∧
    verschlechterungZulaessig true false false = .offen ∧ verschlechterungZulaessig false true false = .offen := by
  decide

/-- § 460 Abs 4: Leitende Angestellte und leitende Ärzte der Träger nach § 427 und des Dachverbandes dürfen
    erst nach vorher eingeholter Zustimmung des Ministers bestellt und entlassen werden.
    @key 10008147/p460/abs4 -/
def bestellungOderEntlassungVerboten (leitendePosition ministerZustimmungVorher : Bool) : Bool :=
  leitendePosition && !ministerZustimmungVorher

theorem asvg_b19_minister :
    bestellungOderEntlassungVerboten true false = true ∧ bestellungOderEntlassungVerboten true true = false ∧
    bestellungOderEntlassungVerboten false false = false := by decide

/-- § 460 Abs 4a: Höchstzahl der ständigen Stellvertreter: für einen leitenden Arzt einer, für einen leitenden
    Angestellten nach § 427 Z 1 oder 3 drei, nach Z 2 zwei; sonst nicht geregelt.
    @key 10008147/p460/abs4a -/
def hoechstzahlStellvertreter (arzt : Bool) (z427 : Nat) : Option Nat :=
  if arzt then some 1
  else if z427 == 1 || z427 == 3 then some 3
  else if z427 == 2 then some 2
  else none

theorem asvg_b19_stellvertreter :
    hoechstzahlStellvertreter false 1 = some 3 ∧ hoechstzahlStellvertreter false 3 = some 3 ∧
    hoechstzahlStellvertreter false 2 = some 2 ∧ hoechstzahlStellvertreter false 4 = none ∧
    hoechstzahlStellvertreter true 2 = some 1 := by decide

/-- § 460a: Ist der Bedienstete zur Geheimhaltung verpflichtet? Nicht gegenüber jemandem, dem er eine
    dienstliche Mitteilung zu machen hat, und nicht, soweit er entbunden ist (Abs 2); sonst, soweit ein Grund
    nach § 6 Abs 1 IFG sie erforderlich und verhältnismäßig macht. Ob der Dienst noch besteht, ist unerheblich
    (Abs 3). Vor der Fassung ab 1. September 2025 offen.
    @key 10008147/p460a/abs1
    @key 10008147/p460a/abs2
    @key 10008147/p460a/abs3 -/
def geheimhaltungspflicht (tag : Datum) (mitteilungspflichtGegenueber entbunden : Bool)
    (ifgGrundErforderlich : Wertung) : Wertung :=
  if tag.lt ⟨2025, 9, 1⟩ then .offen
  else if mitteilungspflichtGegenueber || entbunden then .nein
  else ifgGrundErforderlich

theorem asvg_b19_geheimhaltung :
    geheimhaltungspflicht ⟨2025, 9, 1⟩ false false .ja = .ja ∧
    geheimhaltungspflicht ⟨2025, 8, 31⟩ false false .ja = .offen ∧
    geheimhaltungspflicht ⟨2026, 1, 1⟩ true false .ja = .nein ∧
    geheimhaltungspflicht ⟨2026, 1, 1⟩ false true .ja = .nein ∧
    geheimhaltungspflicht ⟨2026, 1, 1⟩ false false .offen = .offen ∧
    geheimhaltungspflicht ⟨2026, 1, 1⟩ false false .nein = .nein := by decide

/-- Ein Bediensteter nach den Dienstordnungen A, B oder C. -/
structure Bediensteter where
  /-- Letzter Eintritt in den Dienst. -/
  zuletztEingetreten : Datum
  /-- Tag, an dem das für die Alterspension nach § 253 Abs 1 maßgebende Lebensalter erreicht wird. -/
  pensionsalterAm : Datum
  deriving DecidableEq, Repr

/-- § 460b Abs 1 Z 1: Zusätzlicher Satz bis zur Höchstbeitragsgrundlage in Hundertstel Prozent: 1,3 % bei
    Eintritt vor 1996 und Pensionsalter nach dem 31. Dezember 2024, sonst 2,3 %.
    @key 10008147/p460b/abs1/z1 -/
def zusatzSatz (b : Bediensteter) : Nat :=
  if b.zuletztEingetreten.lt ⟨1996, 1, 1⟩ && (Datum.lt ⟨2024, 12, 31⟩ b.pensionsalterAm) then 130 else 230

/-- ‚Summe der Prozentsätze nach Z 1 lit. a‘ (Lesart, Kopf): Versichertensatz der Pensionsversicherung plus 1,3 %. -/
def summeLitA : Nat := Beitragsgrundlage.pvDn + 130

/-- § 460b Abs 1: Pensionsbeitrag von einem Bezug (ohne den Beitrag zur gesetzlichen Pensionsversicherung unter
    der Grenze) als Zähler in Cent mal 10 000: unter der Höchstbeitragsgrundlage der Satz nach Z 1, zwischen
    ihr und dem Doppelten die Summe nach lit a, darüber diese plus 1,45 Prozentpunkte. Vor 2015 keine Rechnung.
    @key 10008147/p460b/abs1/satz4
    @key 10008147/p460b/abs1/z2
    @key 10008147/p460b/abs1/z3 -/
def pensionsbeitrag (tag : Datum) (b : Bediensteter) (h bezug : Nat) : Option Nat :=
  if tag.lt ⟨2015, 1, 1⟩ then none
  else some (min bezug h * zusatzSatz b
    + (min bezug (2 * h) - min bezug h) * summeLitA
    + (bezug - 2 * h) * (summeLitA + 145))

/-- § 460c und § 684 Abs 3: Sicherungsbeitrag (ohne Zusatzbeitrag) von einer Leistung als Zähler in Cent mal
    10 000. Die Sätze gelten je Leistungsteil. Der Schalter zur Pensionseinkommensgrenze: es gilt eine kollektivvertragliche
    Pensionseinkommensgrenze. Vor 2015 keine Rechnung.
    @key 10008147/p460c/t1/satz1
    @key 10008147/p460c/t1/satz2
    @key 10008147/p460c/z1
    @key 10008147/p460c/z2
    @key 10008147/p460c/z3 -/
def sicherungsbeitrag (tag : Datum) (kvGrenze : Bool) (h leistung : Nat) : Option Nat :=
  if tag.lt ⟨2015, 1, 1⟩ then none
  else
    let s1 := h * (if kvGrenze then 50 else 35) / 100
    let s2 := h * (if kvGrenze then 80 else 70) / 100
    let r1 := if kvGrenze then 330 else 350
    let r2 := if kvGrenze then 450 else 500
    let r3 := if kvGrenze then 900 else 1000
    some (min leistung s1 * r1 + (min leistung s2 - min leistung s1) * r2 + (leistung - s2) * r3)

/-- Monatliche Höchstbeitragsgrundlage 2026 in Cent (das 30fache der täglichen). -/
def hbgMonat2026 : Nat := 30 * Beitragsgrundlage.hbgTag2026

/-- Monatliche Höchstbeitragsgrundlage 2027 in Cent. -/
def hbgMonat2027 : Nat := 30 * Beitragsgrundlage.hbgTag2027

theorem asvg_b19_zusatzsatz_stichtage :
    zusatzSatz ⟨⟨1995, 12, 31⟩, ⟨2025, 1, 1⟩⟩ = 130 ∧ zusatzSatz ⟨⟨1996, 1, 1⟩, ⟨2025, 1, 1⟩⟩ = 230 ∧
    zusatzSatz ⟨⟨1995, 12, 31⟩, ⟨2024, 12, 31⟩⟩ = 230 := by decide

/-- **Die Stufen wirken je Leistungsteil**: 2026 ist von 3 465 Euro (50 % von 6 930) der Satz 3,3 %, ein Cent
    darüber nur auf diesen Cent 4,5 %; über 80 % (5 544 Euro) 9 %. -/
theorem asvg_b19_stufen_grenzen :
    hbgMonat2026 = 693000 ∧
    sicherungsbeitrag ⟨2026, 6, 1⟩ true hbgMonat2026 346500 = some (346500 * 330) ∧
    sicherungsbeitrag ⟨2026, 6, 1⟩ true hbgMonat2026 346501 = some (346500 * 330 + 450) ∧
    sicherungsbeitrag ⟨2026, 6, 1⟩ true hbgMonat2026 554400 = some (346500 * 330 + 207900 * 450) ∧
    sicherungsbeitrag ⟨2026, 6, 1⟩ true hbgMonat2026 554401 = some (346500 * 330 + 207900 * 450 + 900) ∧
    sicherungsbeitrag ⟨2026, 6, 1⟩ true hbgMonat2026 600000 = some (346500 * 330 + 207900 * 450 + 45600 * 900) ∧
    sicherungsbeitrag ⟨2027, 6, 1⟩ true hbgMonat2027 600000 = some (370500 * 330 + 222300 * 450 + 7200 * 900) ∧
    sicherungsbeitrag ⟨2015, 1, 1⟩ true hbgMonat2026 100 = some 33000 ∧
    sicherungsbeitrag ⟨2014, 12, 31⟩ true hbgMonat2026 100 = none := by decide

/-- **Ohne kollektivvertragliche Pensionseinkommensgrenze** (§ 684 Abs 3) sind die Schwellen 35 und 70 % und die
    Sätze 3,5, 5 und 10 %.
    @key 10008147/p684/abs3 -/
theorem asvg_b19_stufen_ohne_kv_grenze :
    sicherungsbeitrag ⟨2026, 6, 1⟩ false hbgMonat2026 242550 = some (242550 * 350) ∧
    sicherungsbeitrag ⟨2026, 6, 1⟩ false hbgMonat2026 242551 = some (242550 * 350 + 500) ∧
    sicherungsbeitrag ⟨2026, 6, 1⟩ false hbgMonat2026 485101 = some (242550 * 350 + 242550 * 500 + 1000) := by decide

/-- **Pensionsbeitrag über der Höchstbeitragsgrundlage**: 2026 und lit b von 7 000 Euro Bezug 2,3 % bis 6 930
    und 11,55 % auf die 70 Euro darüber; über dem Doppelten 13 %. -/
theorem asvg_b19_beitrag_stufen :
    pensionsbeitrag ⟨2026, 6, 1⟩ ⟨⟨2000, 1, 1⟩, ⟨2040, 1, 1⟩⟩ hbgMonat2026 700000
      = some (693000 * 230 + 7000 * 1155) ∧
    pensionsbeitrag ⟨2026, 6, 1⟩ ⟨⟨2000, 1, 1⟩, ⟨2040, 1, 1⟩⟩ hbgMonat2026 1386001
      = some (693000 * 230 + 693000 * 1155 + 1 * 1300) ∧
    pensionsbeitrag ⟨2026, 6, 1⟩ ⟨⟨1990, 1, 1⟩, ⟨2030, 1, 1⟩⟩ hbgMonat2026 100000 = some (100000 * 130) ∧
    pensionsbeitrag ⟨2015, 1, 1⟩ ⟨⟨2000, 1, 1⟩, ⟨2040, 1, 1⟩⟩ hbgMonat2026 100 = some 23000 ∧
    pensionsbeitrag ⟨2014, 12, 31⟩ ⟨⟨2000, 1, 1⟩, ⟨2040, 1, 1⟩⟩ hbgMonat2026 100000 = none := by decide

/-- **Nach lit b ist der Gesamtsatz über der Grenze niedriger**: 10,25 + 2,3 = 12,55 % darunter, 11,55 %
    darüber; nach lit a beides 11,55 %. -/
theorem asvg_b19_ueber_hbg_niedriger :
    Beitragsgrundlage.pvDn + zusatzSatz ⟨⟨2000, 1, 1⟩, ⟨2040, 1, 1⟩⟩ = 1255 ∧ summeLitA = 1155 ∧
    Beitragsgrundlage.pvDn + zusatzSatz ⟨⟨1990, 1, 1⟩, ⟨2030, 1, 1⟩⟩ = summeLitA := by decide

/-- § 460d Abs 2 Satz 1 und Abs 3 Satz 1: Eine neue Versicherungsnummer ist zu vergeben, wenn eine Änderung
    des Namens nach § 2 Abs 1 Z 10a Namensänderungsgesetz bewilligt wurde und die Person es beantragt, oder wenn
    eine bundesgesetzliche Regelung die Änderung trägt und sie beantragt wird; sonst ist es offen.
    @key 10008147/p460d/abs2/satz1
    @key 10008147/p460d/abs3/satz1 -/
def neueVersicherungsnummer (namensaenderungZ10a antrag bundesgesetzlicheGrundlage : Bool) : Wertung :=
  if antrag && (namensaenderungZ10a || bundesgesetzlicheGrundlage) then .ja else .offen

theorem asvg_b19_neue_nummer :
    neueVersicherungsnummer true true false = .ja ∧ neueVersicherungsnummer false true true = .ja ∧
    neueVersicherungsnummer true false true = .offen ∧ neueVersicherungsnummer false true false = .offen := by
  decide

/-- § 460e Abs 2 und 3: Dürfen die Träger Daten den Kreditinstituten bereitstellen? Nur bei
    Verschwiegenheitspflicht des Instituts, und dann für gesetzliche Informationspflichten oder wenn es für die
    wirtschaftliche Durchführung ihrer Aufgaben erforderlich ist; sonst ist mit Abs 2 nichts gesagt.
    @key 10008147/p460e/abs2/satz1
    @key 10008147/p460e/abs3 -/
def datenAnKreditinstitut (verschwiegenheit : Bool) (informationspflichtOderErforderlich : Wertung) : Wertung :=
  if !verschwiegenheit then .nein
  else if informationspflichtOderErforderlich = .ja then .ja
  else .offen

theorem asvg_b19_kreditinstitut :
    datenAnKreditinstitut true .ja = .ja ∧ datenAnKreditinstitut false .ja = .nein ∧
    datenAnKreditinstitut true .offen = .offen ∧ datenAnKreditinstitut true .nein = .offen := by decide

end AustrianLawLean.ASVG.Bedienstete460
