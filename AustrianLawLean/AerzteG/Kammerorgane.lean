import AustrianLawLean.AerzteG.Kammerwahl

/-!
# Ärztegesetz 1998: Kammervorstand, Präsident, Kurienversammlungen, Präsidium, Kammeramt, Geheimhaltung, Haushalt (§§ 81 bis 90)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 81 (`NOR40114448`), § 82 (`NOR40114449`), § 83 (`NOR40071993`), § 84 (`NOR40260705`), § 84a (`NOR40071995`), § 84b (`NOR40071996`), § 85 (`NOR40071997`), § 86 (`NOR40279715`),
§ 87 (`NOR40163051`), § 88 (`NOR40022911`), § 89 (`NOR40271132`), § 90 (`NOR40114451`).

Zitate:
* **§ 89 Abs 1 ÄrzteG** (Auszug): „soweit und solange dies aus den in § 6 Abs. 1 des Informationsfreiheitsgesetzes – IFG, BGBl. I Nr. 5/2024, genannten Gründen erforderlich und verhältnismäßig ist.“
* **§ 87 Abs 4 ÄrzteG** (Auszug): „für jene Anteile, welche den aus dem ASVG stammenden Teil übersteigen, einen Pensionssicherungsbeitrag an die Ärztekammer zu leisten“.

## Rechtsprechung

RIS-Abfrage am 2. Jänner 2027 (`ris.py judikatur "ÄrzteG §N"`, Rechtssätze): zu §§ 81 bis 90 Justiz kein Treffer; VwGH/VfGH: § 83 15/1, § 84 6/1, § 85 0/1, § 87 3/0, § 89 0/1 (die Treffer zu §§ 85 und 89 betreffen nicht die Regeln dieses Moduls); §§ 81, 82, 86, 88 und 90 beim VwGH und VfGH nicht gesondert abgefragt.

* VwGH Ro 2016/11/0010 (2016-09-08): Das Veto setzt voraus, dass der Beschluss die Interessen der anderen Kurie wesentlich berührt; Rechtswidrigkeit ist nicht nötig. Wesentlich ist etwa eine unsachliche Benachteiligung, nicht schon ein für die andere Kurie ungünstiger Inhalt. Ein rechtswidriges Veto kann die Aufsichtsbehörde nach § 195 Abs 4 aufheben (`vetoWirksam`, Eingang `wesentlicheBeruehrung`).
* VfGH G101/2022 (2022-09-28): § 84 Abs 4 Z 7 ist verfassungsgemäß. Die Kurienversammlung regelt nur, wie der Not- und Bereitschaftsdienst eingerichtet wird (Dienstzeiten, Sprengel, Vertretung, Honorar); ob es ihn gibt, bestimmt der Gesamtvertrag oder ein anderes Gesetz.
* VfGH E2263/2015 (2016-06-10): Teilt der Präsident einer gewählten Vizepräsidentin mit, dass ihre Funktion durch eine Satzungsänderung weggefallen ist, ist das ein Bescheid.

## Spannungen

### Pensionssicherungsbeitrag der Kammerpensionen

**Art:** Wortlaut. **Wortlaut:** § 87 Abs 4 spricht zugleich vom Überschreiten der Höchstbeitragsgrundlage, von den Anteilen über dem „aus dem ASVG stammenden Teil“ und von Stufen über 100, 150, 200 und 300 Prozent „dieser Leistung“.
**Modell:** `kammerpensionSicherungsbeitrag` rechnet die Stufen nur, wenn der ASVG-Teil die Höchstbeitragsgrundlage nicht übersteigt; sonst nichts.

## Annahmen

* Die Fristenunterbrechung 2020 (COVID-19) bleibt außer Betracht: Gerechnet wird die Fassung am 1. Jänner 2027.
* § 89 in der Fassung des BGBl. I Nr. 50/2025 gilt ab 1. September 2025 (§ 254a); früher offen.
* Die Höchstbeitragsgrundlage (§ 108 ASVG) ist eine Eingabe in Cent je Monat; Beträge werden auf volle Cent abgerundet.
* § 86 Abs 3 und 4 in der Fassung BGBl. I Nr. 65/2026 gilt ab dem Tag nach deren Kundmachung; das Modul rechnet die Fassung am 1. Jänner 2027.
* Bei einer Frist in Wochen für eine Einberufung oder Vorlage ist offen, ob ein Ende am Wochenende auf den Werktag rückt.

## Nicht modelliert

Bestellungen, Vorschlagsrechte, Zusammensetzungen und Verwaltung.

* `@nicht-modelliert 10011138/p86/abs4/satz5: Stimmrecht des gewählten Vizepräsidenten nur ohne den Präsidenten; bestimmt die Eingabe „stimmberechtigt“ von praesidiumBeschluss`
* `@nicht-modelliert 10011138/p86/abs4/satz6: Vorlage dringender Beschlüsse an den Vorstand, Organhandeln`
* `@nicht-modelliert 10011138/p83/abs1/satz5: Mitzeichnung finanzieller Geschäftsstücke durch den Finanzreferenten`
* `@nicht-modelliert 10011138/p81/abs8: Besorgung durch das Präsidium in dringenden Fällen, Kann-Bestimmung`
* `@nicht-modelliert 10011138/p81/abs2/satz1: Teilnahme ohne Stimmrecht`
* `@nicht-modelliert 10011138/p81/abs2/satz2-3: Vertretung, wenn der Vorsitzende Zahnarzt ist`
* `@nicht-modelliert 10011138/p81/abs4: Ende mit der Konstituierung, ohne Rechtsfolge für den Arzt`
* `@nicht-modelliert 10011138/p81/abs6/satz2: Einleitung der Beispiele („gehören auch“)`
* `@nicht-modelliert 10011138/p81/abs6/z1-2: Beispiele der Aufgaben („gehören auch“)`
* `@nicht-modelliert 10011138/p81/abs7/satz1-8: Beschlussfassung wie in der Vollversammlung; rechnet Kammerwahl.angenommen`
* `@nicht-modelliert 10011138/p81/abs9/satz1: Nachnominierung, Organhandeln`
* `@nicht-modelliert 10011138/p81/abs9/satz2: Wirkung der Nominierung`
* `@nicht-modelliert 10011138/p81/abs10: sinngemäße Anwendung der Protokollregeln`
* `@nicht-modelliert 10011138/p82/t1: beratende Ausschüsse, Kann-Bestimmung`
* `@nicht-modelliert 10011138/p83/abs1/satz1: Vertretung nach außen`
* `@nicht-modelliert 10011138/p83/abs1/satz2: Wahrung der Einheit des Standes`
* `@nicht-modelliert 10011138/p83/abs1/satz3: Durchführung der Beschlüsse`
* `@nicht-modelliert 10011138/p83/abs1/satz4: Geschäftsleitung`
* `@nicht-modelliert 10011138/p83/abs2/satz1: Gegenzeichnung durch den Präsidenten; Ablehnungsgründe in gegenzeichnungAblehnbar`
* `@nicht-modelliert 10011138/p83/abs5/satz1: Entscheidung des Präsidenten bei Zweifel über die Kompetenz`
* `@nicht-modelliert 10011138/p83/abs5/satz2: Vorlage an den Vorstand, Kann-Bestimmung`
* `@nicht-modelliert 10011138/p83/abs6: Dienstverträge der Kammerangestellten`
* `@nicht-modelliert 10011138/p83/abs7: Einberufung und Vorsitz`
* `@nicht-modelliert 10011138/p83/abs8/satz1-2: Vertretung bei Verhinderung`
* `@nicht-modelliert 10011138/p83/abs10/satz1-3: Nachfolge nach Vertrauensentzug, Satzung und Wahlordnung`
* `@nicht-modelliert 10011138/p84/abs1/satz1: Zusammensetzung der Kurienversammlung`
* `@nicht-modelliert 10011138/p84/abs1/satz2: erstmalige Einberufung`
* `@nicht-modelliert 10011138/p84/abs2/satz12: Wahl der weiteren Vorstandsmitglieder`
* `@nicht-modelliert 10011138/p84/abs3/satz1: ausschließliche Aufgaben der Angestelltenkurie, Vorbehalte zugunsten von Gewerkschaft und Betriebsrat`
* `@nicht-modelliert 10011138/p84/abs3/z1-7: Aufgabenkatalog`
* `@nicht-modelliert 10011138/p84/abs4/satz1: ausschließliche Aufgaben der Niedergelassenenkurie`
* `@nicht-modelliert 10011138/p84/abs4/z1-14: Aufgabenkatalog`
* `@nicht-modelliert 10011138/p84a/abs1/satz1: Kurienausschuss, Kann-Bestimmung`
* `@nicht-modelliert 10011138/p84a/abs1/satz2: Größe`
* `@nicht-modelliert 10011138/p84a/abs1/satz3: Satzung`
* `@nicht-modelliert 10011138/p84a/abs1/satz4: Einladung des Präsidenten`
* `@nicht-modelliert 10011138/p84a/abs2/satz1: Zuständigkeit in dringenden Sachen`
* `@nicht-modelliert 10011138/p84a/abs2/satz2: Bericht an die Kurienversammlung`
* `@nicht-modelliert 10011138/p84b/t1/satz1: Niederlassungsausschuss, Satzungspflicht`
* `@nicht-modelliert 10011138/p84b/z1-2: Besetzung und Zahl`
* `@nicht-modelliert 10011138/p84b/s1: Satzungsermächtigung`
* `@nicht-modelliert 10011138/p85/abs1/satz1: Durchführung durch den Obmann`
* `@nicht-modelliert 10011138/p85/abs1/satz3: Vertretung durch die Stellvertreter`
* `@nicht-modelliert 10011138/p85/abs1/satz4: Vertretung durch das älteste Mitglied`
* `@nicht-modelliert 10011138/p85/abs2: Fertigung und Gegenzeichnung`
* `@nicht-modelliert 10011138/p85/abs3/satz1: Weiterführung durch den Stellvertreter`
* `@nicht-modelliert 10011138/p85/abs3/satz4: Nachfolge, wenn beiden Stellvertretern das Vertrauen entzogen ist`
* `@nicht-modelliert 10011138/p85/abs3/satz5: Verweis auf die Wahlordnung`
* `@nicht-modelliert 10011138/p86/abs1/satz1-2: Zusammensetzung, Einberufung`
* `@nicht-modelliert 10011138/p86/abs2/z1-2: Aufgaben`
* `@nicht-modelliert 10011138/p86/abs2/satz1: Aufgaben des Präsidiums`
* `@nicht-modelliert 10011138/p86/abs3/satz1: Zuständigkeit in Dienstsachen`
* `@nicht-modelliert 10011138/p87/abs1/satz1-3: Leitung des Kammeramts`
* `@nicht-modelliert 10011138/p87/abs2/satz1-2: Aufgaben`
* `@nicht-modelliert 10011138/p87/abs2/z1-4: Aufgaben, „insbesondere“`
* `@nicht-modelliert 10011138/p87/abs3/satz1-2: Dienstordnung`
* `@nicht-modelliert 10011138/p88/t1: Angelobung`
* `@nicht-modelliert 10011138/p90/abs1/s1/satz2-3: Betrauung eines Dritten`
* `@nicht-modelliert 10011138/p90/abs2/satz1: Kurienvoranschlag, Kann-Bestimmung`
* `@nicht-modelliert 10011138/p90/abs2/satz2: Einbeziehung in den Kammerhaushalt`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 81 bis 90 ÄrzteG (Vorstand, Präsident, Kurienobmann, Präsidium, Geheimhaltung, Haushaltsprovisorium) | `aerzteg_veto_nur_bei_wesentlicher_beruehrung`, `aerzteg_praesident_stimmt_nur_in_eigener_kurie`, `aerzteg_geheimhaltung_nur_soweit_erforderlich`, `aerzteg_provisorium_je_monat_ein_zwoelftel`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Kammerorgane

open AustrianLawLean.AerzteG.Kammerzugehoerigkeit (Kurie)
open AustrianLawLean.AerzteG.Kammerwahl (Abstimmung Kurienstimme viertelDerKurie beschlussfaehig)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Kammervorstand (§ 81) -/

/-- @key 10011138/p81/abs1/satz1, 10011138/p81/abs1/z1, 10011138/p81/abs1/z2, 10011138/p81/abs1/z3, 10011138/p81/abs1/z4, 10011138/p81/abs1/z5, 10011138/p81/abs1/s1
    § 81 Abs 1: Die Zahl der weiteren Mitglieder ist gerade, mindestens vier, höchstens 26 und je Kurie gleich. -/
def weitereMitgliederZulaessig (angestellte niedergelassene : Nat) : Bool :=
  angestellte == niedergelassene && 4 ≤ angestellte + niedergelassene && angestellte + niedergelassene ≤ 26

/-- @key 10011138/p81/abs3/satz1, 10011138/p81/abs3/satz2
    § 81 Abs 3: Finanzreferent und Stellvertreter wählt der Vorstand aus seiner Mitte; Präsident und Kurienobmänner sind als Finanzreferent nicht wählbar (zum Stellvertreter sagt der Satz nichts). -/
def finanzreferentWaehlbar (vorstandsmitglied praesident kurienobmann : Bool) : Bool := vorstandsmitglied && !praesident && !kurienobmann

/-- @key 10011138/p81/abs5/satz1, 10011138/p81/abs5/satz2
    § 81 Abs 5: mindestens einmal im Vierteljahr; auf schriftliches Verlangen mit Grund durch mindestens ein Viertel binnen zwei Wochen einzuberufen und binnen drei Wochen ab Einlangen abzuhalten. -/
def vorstandssitzungRechtzeitig (einlangen sitzung : Datum) (verlangende gesamt : Nat) (schriftlich mitGrund : Bool) : Wertung :=
  if !(schriftlich && mitGrund && 0 < verlangende && gesamt ≤ 4 * verlangende && verlangende ≤ gesamt) then .offen
  else if Datum.lt sitzung einlangen then .offen
  else rechtzeitigMitOderOhneVerschiebung (einlangen.plusTage 21) sitzung

/-- Die Einberufung selbst (zwei Wochen). -/
def einberufungRechtzeitig (einlangen einberufen : Datum) : Wertung :=
  if Datum.lt einberufen einlangen then .offen
  else rechtzeitigMitOderOhneVerschiebung (einlangen.plusTage 14) einberufen

/-- Mindestens vier Sitzungen im Jahr, je eine pro Vierteljahr. -/
def vierteljaehrlichErfuellt (quartale : List Bool) : Bool := quartale.length == 4 && quartale.all id

/-- @key 10011138/p81/abs6/satz1, 10011138/p81/abs6/s1
    § 81 Abs 6: Der Vorstand ist zuständig, soweit nicht ausdrücklich anderen Organen zugewiesen; er kann einer Kurienversammlung mit zwei Dritteln der gültigen Stimmen Angelegenheiten zuweisen. -/
def vorstandZustaendig (anderemOrganZugewiesen zugewiesenAnKurie : Bool) : Bool := !anderemOrganZugewiesen && !zugewiesenAnKurie

/-- Die Zuweisung an eine Kurienversammlung braucht zwei Drittel der gültigen Stimmen. -/
def zuweisungAnKurieBeschlossen (ja nein : Nat) : Bool := 0 < ja && 2 * (ja + nein) ≤ 3 * ja

/-! ## Präsident (§ 83) -/

/-- @key 10011138/p83/abs2/satz2, 10011138/p83/abs2/z1, 10011138/p83/abs2/z2, 10011138/p83/abs2/z3
    § 83 Abs 2: Die Gegenzeichnung darf nur abgelehnt werden, wenn der Beschluss die Kompetenz überschreitet, rechtswidrig zustande kam oder binnen zwei Wochen nach Vorlage zur Unterschrift das Vetoverfahren eingeleitet wird. -/
def gegenzeichnungAblehnbar (kompetenzUeberschritten rechtswidrigZustande vetoEingeleitetInZweiWochen : Bool) : Bool :=
  kompetenzUeberschritten || rechtswidrigZustande || vetoEingeleitetInZweiWochen

/-- @key 10011138/p83/abs3/satz1, 10011138/p83/abs3/satz2, 10011138/p83/abs4/satz2
    § 83 Abs 3 und 4: Veto gegen Kurienbeschlüsse, die die Interessen der anderen Kurie wesentlich berühren, außer in arbeits- oder dienstrechtlichen Angelegenheiten, binnen zwei Wochen ab Vorlage. -/
def vetoWirksam (wesentlicheBeruehrung : Wertung) (arbeitsOderDienstrecht : Bool) (vorlage veto : Datum) : Wertung :=
  if arbeitsOderDienstrecht then .nein
  else if Datum.lt veto vorlage then .offen
  else wesentlicheBeruehrung.und (rechtzeitigMitOderOhneVerschiebung (vorlage.plusTage 14) veto)

/-- @key 10011138/p83/abs4/satz1
    § 83 Abs 4: Kurienbeschlüsse samt Protokollen binnen vier Wochen ab Beschlussfassung dem Präsidenten vorzulegen. -/
def vorlageRechtzeitig (beschluss vorlage : Datum) : Wertung :=
  if Datum.lt vorlage beschluss then .offen
  else rechtzeitigMitOderOhneVerschiebung (beschluss.plusTage 28) vorlage

/-- @key 10011138/p83/abs9/satz1, 10011138/p83/abs9/satz2, 10011138/p83/abs9/satz3
    § 83 Abs 9: Vertrauensentzug durch die Vollversammlung mit Zweidrittelmehrheit bei Anwesenheit der Hälfte und Zustimmung eines Viertels jeder Kurienversammlung. -/
def vertrauenEntzogen (a : Abstimmung) (angestellte niedergelassene : Kurienstimme) : Wertung :=
  if !(beschlussfaehig a && 0 < a.ja && 2 * (a.ja + a.nein) ≤ 3 * a.ja) then .nein
  else (viertelDerKurie angestellte).und (viertelDerKurie niedergelassene)

/-- @key 10011138/p83/abs11/satz1, 10011138/p83/abs11/satz2, 10011138/p83/abs11/satz3
    § 83 Abs 11: Der Präsident nimmt an allen Kurienversammlungen teil, stellt Anträge und Tagesordnungspunkte, stimmt aber nur in seiner Kurie. -/
def praesidentStimmberechtigt (eigene versammlung : Kurie) : Bool := eigene == versammlung

/-! ## Kurienversammlung und Kurienobmann (§§ 84, 85) -/

/-- Die Gruppen für die Paarung von Obmann und erstem Stellvertreter. -/
inductive Fach where
  /-- Ausschließlich selbständig berufsausübend (Angestelltenkurie). -/
  | selbstaendig
  /-- Turnusarzt. -/
  | turnus
  /-- Allgemeinmedizin oder Allgemeinmedizin und Familienmedizin (Niedergelassene). -/
  | allgemein
  /-- Facharzt. -/
  | facharzt
  deriving DecidableEq, Repr

/-- @key 10011138/p84/abs2/satz6, 10011138/p84/abs2/satz9
    § 84 Abs 2: Ist der Obmann aus der einen Gruppe, ist der erste Stellvertreter aus der anderen zu wählen. -/
def ersterStellvertreterAus : Fach → Fach
  | .selbstaendig => .turnus
  | .turnus => .selbstaendig
  | .allgemein => .facharzt
  | .facharzt => .allgemein

/-- @key 10011138/p84/abs2/satz7, 10011138/p84/abs2/satz8
    § 84 Abs 2: Ist weder Obmann noch erster Stellvertreter in Leitungsfunktion, ist (in der Angestelltenkurie) ein solcher Arzt zweiter Stellvertreter, wenn einer zur Verfügung steht; der einzige gilt als gewählt, sofern er nicht verzichtet. -/
def zweiterMitLeitungZwingend (obmannOderErsterMitLeitung verfuegbar : Bool) : Bool := !obmannOderErsterMitLeitung && verfuegbar

/-- Der einzige verfügbare Arzt mit Leitungsfunktion gilt ohne Wahl als gewählt, wenn er nicht verzichtet. -/
def giltAlsGewaehlt (einziger verzichtet : Bool) : Bool := einziger && !verzichtet

/-- @key 10011138/p84/abs2/satz11, 10011138/p84/abs2/satz13, 10011138/p84/abs2/satz17
    § 84 Abs 2: Vertrauensentzug mit zwei Dritteln der gültigen Stimmen, sonst Mehrheiten wie in der Vollversammlung. -/
def kurieVertrauenEntzogen (ja nein : Nat) : Bool := 0 < ja && 2 * (ja + nein) ≤ 3 * ja

/-- @key 10011138/p84/abs2/satz10, 10011138/p84/abs2/satz1, 10011138/p84/abs2/satz2, 10011138/p84/abs2/satz3, 10011138/p84/abs2/satz4, 10011138/p84/abs2/satz5
    § 84 Abs 2: Wahl des Obmanns und der Stellvertreter mit absoluter Mehrheit; sonst engere Wahl der zwei Stimmenstärksten, bei Gleichstand Los. Erster Wahlgang ergibt die Gewählten oder die engere Wahl. Der Präsident darf nicht Kurienobmann oder Stellvertreter sein. -/
def obmannGewaehlt (kandidatIstPraesident : Bool) (gueltig ja : Nat) : Bool := !kandidatIstPraesident && ja ≤ gueltig && gueltig < 2 * ja

/-- Ergebnis der engeren Wahl; Gleichstand ist Losentscheid. -/
def engereWahl (a b : Nat) : Option Bool := if a = b then none else some (b < a)

/-- @key 10011138/p84/abs2/satz14, 10011138/p84/abs2/satz15, 10011138/p84/abs2/satz16
    § 84 Abs 2: In dringenden Fällen schriftliche Abstimmung: alle anschreiben, gültig, wenn mindestens die Hälfte antwortet, Beschluss mit absoluter Mehrheit. -/
def schriftlichBeschlossen (dringend alleAngeschrieben : Bool) (mitglieder antworten ja nein : Nat) : Bool :=
  dringend && alleAngeschrieben && mitglieder ≤ 2 * antworten && antworten ≤ mitglieder && nein < ja

/-- @key 10011138/p84a/abs3
    § 84a Abs 3: Im Kurienausschuss hat der Präsident kein Stimmrecht. -/
def praesidentImAusschussStimmberechtigt (kurienausschuss : Bool) : Wertung := if kurienausschuss then .nein else .offen

/-- @key 10011138/p85/abs1/satz2
    § 85 Abs 1: Der Obmann beruft die Kurienversammlung mindestens viermal im Jahr ein. -/
def kurieEinberufenErfuellt (sitzungenImJahr : Nat) : Bool := 4 ≤ sitzungenImJahr

/-- @key 10011138/p85/abs3/satz2, 10011138/p85/abs3/satz3
    § 85 Abs 3: Nach dem Vertrauensentzug beruft der Stellvertreter binnen zwei Wochen eine außerordentliche Tagung ein; diese muss binnen zwei Wochen abgehalten werden (ab der Einberufung gerechnet). -/
def neuwahlRechtzeitig (entzug einberufung tagung : Datum) : Wertung :=
  if Datum.lt einberufung entzug || Datum.lt tagung einberufung then .offen
  else (rechtzeitigMitOderOhneVerschiebung (entzug.plusTage 14) einberufung).und
    (rechtzeitigMitOderOhneVerschiebung (einberufung.plusTage 14) tagung)

/-! ## Präsidium (§ 86) -/

/-- @key 10011138/p86/abs4/satz1, 10011138/p86/abs4/satz2, 10011138/p86/abs4/satz3, 10011138/p86/abs4/satz4
    § 86 Abs 4: beschlussfähig mit der Hälfte der Stimmberechtigten, absolute Mehrheit, bei Gleichstand entscheidet der Präsident; Enthaltungen zählen nicht. -/
def praesidiumBeschluss (stimmberechtigt anwesend ja nein : Nat) (praesidentStimmtJa : Bool) : Bool :=
  stimmberechtigt ≤ 2 * anwesend && anwesend ≤ stimmberechtigt && (nein < ja || (ja = nein && 0 < ja && praesidentStimmtJa))

/-- @key 10011138/p86/abs3/satz2, 10011138/p86/abs3/satz3, 10011138/p86/abs3/satz4
    § 86 Abs 3: schriftliche Personalbeschlüsse, alle angeschrieben, Antwort von mehr als der Hälfte. -/
def personalSchriftlich (alleAngeschrieben : Bool) (stimmberechtigt antworten : Nat) : Bool :=
  alleAngeschrieben && stimmberechtigt < 2 * antworten && antworten ≤ stimmberechtigt

/-! ## Kammeramt, Pensionssicherungsbeitrag (§ 87 Abs 4) -/

/-- @key 10011138/p87/abs4/satz1, 10011138/p87/abs4/satz2, 10011138/p87/abs4/satz3, 10011138/p87/abs4/z1, 10011138/p87/abs4/z2, 10011138/p87/abs4/z3, 10011138/p87/abs4/z4
    § 87 Abs 4: Pensionssicherungsbeitrag aus direkter Leistungszusage der Dienstordnung, 5, 10, 20, 25 Prozent für die Teile über 100, 150, 200 und 300 Prozent der monatlichen Höchstbeitragsgrundlage; auch für Sonderzahlungen. Ohne direkte Zusage 0. Bei ASVG-Teil über der Grundlage nichts (Spannung). -/
def kammerpensionSicherungsbeitrag (direkteZusage : Bool) (leistung asvgTeil hbg : Nat) : Option Nat :=
  if !direkteZusage then some 0
  else if hbg < asvgTeil then none
  else
    let stufe (von bis : Nat) : Nat := min leistung bis - min leistung von
    some ((5 * stufe hbg (hbg * 3 / 2) + 10 * stufe (hbg * 3 / 2) (hbg * 2) + 20 * stufe (hbg * 2) (hbg * 3) +
      25 * (leistung - min leistung (hbg * 3))) / 100)

/-! ## Geheimhaltung (§ 89) -/

/-- § 89 in der Fassung des BGBl. I Nr. 50/2025 gilt ab 1. September 2025 (§ 254a). -/
def geheimhaltungStichtag : Datum := ⟨2025, 9, 1⟩

/-- Wer nach § 89 verpflichtet ist. -/
structure Amtstraeger where
  /-- Funktionär, Referent oder Personal der Ärztekammer. -/
  kammerfunktion : Bool
  /-- Schon nach anderen gesetzlichen Bestimmungen zur Geheimhaltung verpflichtet. -/
  anderweitigVerpflichtet : Bool
  /-- Die Information ist ausschließlich aus der amtlichen Tätigkeit bekannt. -/
  ausschliesslichAmtlich : Bool
  deriving DecidableEq, Repr

/-- @key 10011138/p89/abs1
    § 89 Abs 1: Geheimhaltung, soweit und solange aus Gründen des § 6 Abs 1 IFG erforderlich und verhältnismäßig; anderweitige Pflichten gehen vor (dann offen, ob und was). -/
def geheimzuhalten (stichtag : Datum) (a : Amtstraeger) (erforderlich : Wertung) : Wertung :=
  if Datum.lt stichtag geheimhaltungStichtag then .offen
  else if !(a.kammerfunktion && a.ausschliesslichAmtlich) then .offen
  else if a.anderweitigVerpflichtet then .offen
  else erforderlich

/-- @key 10011138/p89/abs2
    § 89 Abs 2: Die Aufsichtsbehörde entbindet auf Verlangen eines Gerichts oder einer Verwaltungsbehörde, oder auf Verlangen der betroffenen Person, wenn aus der Ladung erkennbar ist, dass die Geheimhaltung berührt sein könnte; nur im Interesse der Rechtspflege oder im öffentlichen Interesse. -/
def zuEntbinden (verlangenGerichtOderBehoerde verlangenBetroffene ladungZeigtGeheimnis : Bool) (interesse : Wertung) : Wertung :=
  if verlangenGerichtOderBehoerde || (verlangenBetroffene && ladungZeigtGeheimnis) then interesse else .offen

/-! ## Haushalt (§ 90) -/

/-- @key 10011138/p90/abs1/satz1, 10011138/p90/abs1/z1, 10011138/p90/abs1/z2, 10011138/p90/abs1/s1/satz1
    § 90 Abs 1: Der Vorstand legt den Jahresvoranschlag bis 15. Dezember für das nächste und den Rechnungsabschluss bis 30. Juni für das abgelaufene Jahr vor. -/
def vorlageHaushaltRechtzeitig (voranschlag : Bool) (jahr : Nat) (vorgelegt : Datum) : Bool :=
  if voranschlag then Datum.le vorgelegt ⟨jahr, 12, 15⟩ else Datum.le vorgelegt ⟨jahr, 6, 30⟩

/-- @key 10011138/p90/abs3/satz1, 10011138/p90/abs3/satz2, 10011138/p90/abs3/z1, 10011138/p90/abs3/z2, 10011138/p90/abs3/s1/satz1
    § 90 Abs 3: Ohne Jahresvoranschlag höchstens je Monat ein Zwölftel: nach dem vorgelegten Entwurf in den ersten vier Monaten, sonst nach dem letzten Voranschlag. `monat` zählt 1 bis 12. -/
def provisoriumGrenze (entwurfVorgelegt : Bool) (entwurf letzter monat : Nat) : Option Nat :=
  if monat < 1 || 12 < monat then none
  else some ((if entwurfVorgelegt && monat ≤ 4 then entwurf else letzter) / 12)

/-- @key 10011138/p90/abs3/s1/satz2
    § 90 Abs 3: Ausgaben zur Erfüllung von Verpflichtungen sind bei Fälligkeit zu leisten (auch über dem Zwölftel). -/
def verpflichtungBeiFaelligkeit (zurErfuellungVonVerpflichtungen faellig : Bool) : Wertung :=
  if zurErfuellungVonVerpflichtungen && faellig then .ja else .offen

/-! ## Sätze und Beispiele -/

/-- Ein Veto geht nur bei wesentlicher Berührung und nie bei Arbeitsrecht. -/
theorem aerzteg_veto_nur_bei_wesentlicher_beruehrung :
    vetoWirksam .ja false ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ vetoWirksam .nein false ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .nein ∧
    vetoWirksam .ja true ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧ vetoWirksam .ja false ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel

/-- Der Präsident stimmt nur in seiner eigenen Kurie. -/
theorem aerzteg_praesident_stimmt_nur_in_eigener_kurie :
    praesidentStimmberechtigt .angestellte .angestellte = true ∧ praesidentStimmberechtigt .angestellte .niedergelassene = false := by decide

/-- Die Schweigepflicht der Funktionäre hängt an der Erforderlichkeit. -/
theorem aerzteg_geheimhaltung_nur_soweit_erforderlich :
    geheimzuhalten ⟨2027, 1, 1⟩ ⟨true, false, true⟩ .nein = .nein ∧ geheimzuhalten ⟨2027, 1, 1⟩ ⟨true, false, true⟩ .ja = .ja ∧
    geheimzuhalten ⟨2025, 8, 31⟩ ⟨true, false, true⟩ .ja = .offen ∧ geheimzuhalten ⟨2025, 9, 1⟩ ⟨true, false, true⟩ .ja = .ja := by decide

/-- Im Provisorium je Monat ein Zwölftel, nach dem Entwurf nur bis April. -/
theorem aerzteg_provisorium_je_monat_ein_zwoelftel :
    provisoriumGrenze true 1200 2400 4 = some 100 ∧ provisoriumGrenze true 1200 2400 5 = some 200 ∧
    provisoriumGrenze false 1200 2400 1 = some 200 ∧ provisoriumGrenze true 1200 2400 13 = none := by decide

example : weitereMitgliederZulaessig 2 2 = true ∧ weitereMitgliederZulaessig 13 13 = true ∧ weitereMitgliederZulaessig 1 1 = false ∧
    weitereMitgliederZulaessig 14 14 = false ∧ weitereMitgliederZulaessig 3 2 = false := by decide
example : finanzreferentWaehlbar true false false = true ∧ finanzreferentWaehlbar true true false = false ∧
    finanzreferentWaehlbar true false true = false ∧ finanzreferentWaehlbar false false false = false := by decide
example : vorstandssitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ 5 20 true true = .ja ∧
    vorstandssitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ 5 20 true true = .nein ∧
    vorstandssitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ 4 20 true true = .offen ∧
    vorstandssitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ 5 20 true true = .offen ∧
    vorstandssitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ 21 20 true true = .offen ∧
    vorstandssitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ 5 20 false true = .offen ∧
    vorstandssitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ 5 20 true false = .offen ∧
    vorstandssitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ 0 0 true true = .offen := by decide +kernel
example : einberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ einberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    einberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel
example : vierteljaehrlichErfuellt [true, true, true, true] = true ∧ vierteljaehrlichErfuellt [true, true, false, true] = false ∧
    vierteljaehrlichErfuellt [true] = false := by decide
example : vorstandZustaendig false false = true ∧ vorstandZustaendig true false = false ∧ vorstandZustaendig false true = false ∧
    zuweisungAnKurieBeschlossen 6 3 = true ∧ zuweisungAnKurieBeschlossen 6 4 = false ∧ zuweisungAnKurieBeschlossen 0 0 = false := by decide
example : gegenzeichnungAblehnbar true false false = true ∧ gegenzeichnungAblehnbar false true false = true ∧
    gegenzeichnungAblehnbar false false true = true ∧ gegenzeichnungAblehnbar false false false = false := by decide
example : vetoWirksam .offen false ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ = .offen ∧ vetoWirksam .ja false ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel
example : vorlageRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja ∧ vorlageRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .nein ∧
    vorlageRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel
def kurieK (j : Nat) : Kurienstimme := ⟨20, 12, j⟩
def abwahl (ja nein anwesend : Nat) : Abstimmung := ⟨20, anwesend, ja, nein, false, false⟩
example : vertrauenEntzogen (abwahl 8 4 10) (kurieK 5) (kurieK 5) = .ja ∧ vertrauenEntzogen (abwahl 8 5 10) (kurieK 5) (kurieK 5) = .nein ∧
    vertrauenEntzogen (abwahl 8 4 9) (kurieK 5) (kurieK 5) = .nein ∧ vertrauenEntzogen (abwahl 8 4 10) (kurieK 5) (kurieK 2) = .nein ∧
    vertrauenEntzogen (abwahl 0 0 10) (kurieK 5) (kurieK 5) = .nein := by decide
example : ersterStellvertreterAus .selbstaendig = .turnus ∧ ersterStellvertreterAus .turnus = .selbstaendig ∧
    ersterStellvertreterAus .allgemein = .facharzt ∧ ersterStellvertreterAus .facharzt = .allgemein := by decide
example : zweiterMitLeitungZwingend false true = true ∧ zweiterMitLeitungZwingend true true = false ∧ zweiterMitLeitungZwingend false false = false ∧
    giltAlsGewaehlt true false = true ∧ giltAlsGewaehlt true true = false ∧ giltAlsGewaehlt false false = false := by decide
example : kurieVertrauenEntzogen 8 4 = true ∧ kurieVertrauenEntzogen 8 5 = false ∧ kurieVertrauenEntzogen 0 0 = false := by decide
example : obmannGewaehlt false 10 6 = true ∧ obmannGewaehlt false 10 5 = false ∧ obmannGewaehlt false 10 11 = false ∧ obmannGewaehlt true 10 6 = false ∧ engereWahl 6 4 = some true ∧
    engereWahl 4 6 = some false ∧ engereWahl 5 5 = none := by decide
example : schriftlichBeschlossen true true 10 5 3 2 = true ∧ schriftlichBeschlossen true true 10 4 3 1 = false ∧
    schriftlichBeschlossen false true 10 5 3 2 = false ∧ schriftlichBeschlossen true false 10 5 3 2 = false ∧
    schriftlichBeschlossen true true 10 11 3 2 = false ∧ schriftlichBeschlossen true true 10 6 3 3 = false := by decide
example : praesidentImAusschussStimmberechtigt true = .nein ∧ praesidentImAusschussStimmberechtigt false = .offen ∧
    kurieEinberufenErfuellt 4 = true ∧ kurieEinberufenErfuellt 3 = false := by decide
example : neuwahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ ⟨2027, 3, 29⟩ = .ja ∧ neuwahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ ⟨2027, 3, 29⟩ = .nein ∧
    neuwahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ ⟨2027, 3, 31⟩ = .nein ∧
    neuwahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ ⟨2027, 3, 30⟩ = .offen ∧ neuwahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ ⟨2027, 3, 1⟩ = .offen ∧
    neuwahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ = .offen := by decide +kernel
example : praesidiumBeschluss 4 2 2 0 false = true ∧ praesidiumBeschluss 4 1 1 0 true = false ∧ praesidiumBeschluss 4 2 1 1 true = true ∧
    praesidiumBeschluss 4 2 1 1 false = false ∧ praesidiumBeschluss 4 5 3 0 true = false ∧ praesidiumBeschluss 4 2 0 0 true = false := by decide
example : personalSchriftlich true 4 3 = true ∧ personalSchriftlich true 4 2 = false ∧ personalSchriftlich false 4 3 = false ∧
    personalSchriftlich true 4 5 = false := by decide
-- Der 29. März 2027 ist Ostermontag.
-- Höchstbeitragsgrundlage 1 000 Euro, Leistung 4 000 Euro: 5 % von 500, 10 % von 500, 20 % von 1 000, 25 % von 1 000 = 525 Euro.
example : kammerpensionSicherungsbeitrag true 400000 100000 100000 = some 52500 ∧
    kammerpensionSicherungsbeitrag true 100000 50000 100000 = some 0 ∧
    kammerpensionSicherungsbeitrag true 150000 50000 100000 = some 2500 ∧
    kammerpensionSicherungsbeitrag true 400000 100001 100000 = none ∧
    kammerpensionSicherungsbeitrag false 400000 100000 100000 = some 0 := by decide
example : geheimzuhalten ⟨2027, 1, 1⟩ ⟨false, false, true⟩ .ja = .offen ∧ geheimzuhalten ⟨2027, 1, 1⟩ ⟨true, false, false⟩ .ja = .offen ∧
    geheimzuhalten ⟨2027, 1, 1⟩ ⟨true, true, true⟩ .ja = .offen := by decide
example : zuEntbinden true false false .ja = .ja ∧ zuEntbinden false true true .ja = .ja ∧ zuEntbinden false true false .ja = .offen ∧
    zuEntbinden false false true .ja = .offen ∧ zuEntbinden true false false .nein = .nein := by decide
example : vorlageHaushaltRechtzeitig true 2027 ⟨2027, 12, 15⟩ = true ∧ vorlageHaushaltRechtzeitig true 2027 ⟨2027, 12, 16⟩ = false ∧
    vorlageHaushaltRechtzeitig false 2027 ⟨2027, 6, 30⟩ = true ∧ vorlageHaushaltRechtzeitig false 2027 ⟨2027, 7, 1⟩ = false := by decide
example : provisoriumGrenze false 1200 2400 0 = none ∧ verpflichtungBeiFaelligkeit true true = .ja ∧
    verpflichtungBeiFaelligkeit true false = .offen ∧ verpflichtungBeiFaelligkeit false true = .offen := by decide

-- Grenzfälle: Stichtage selbst, genau erreichte Quoten, kleinste Zahlen.
example : weitereMitgliederZulaessig 2 2 = true ∧ weitereMitgliederZulaessig 1 1 = false := by decide
example : vorstandssitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 1 1 true true = .ja ∧ einberufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    vetoWirksam .ja false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ vorlageRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    vorlageRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ = .nein ∧ neuwahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel
example : zuweisungAnKurieBeschlossen 1 0 = true ∧ kurieVertrauenEntzogen 1 0 = true ∧ obmannGewaehlt false 10 10 = true ∧
    vertrauenEntzogen (abwahl 1 0 10) (kurieK 5) (kurieK 5) = .ja ∧ schriftlichBeschlossen true true 10 10 6 4 = true := by decide
example : praesidiumBeschluss 3 1 1 0 false = false ∧ praesidiumBeschluss 4 4 3 1 false = true ∧ praesidiumBeschluss 4 3 1 2 true = false ∧
    personalSchriftlich true 4 4 = true ∧ provisoriumGrenze false 1200 2400 12 = some 200 := by decide

end AustrianLawLean.AerzteG.Kammerorgane
