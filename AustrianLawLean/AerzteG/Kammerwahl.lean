import AustrianLawLean.AerzteG.Kammerzugehoerigkeit
import AustrianLawLean.NRWO.Mandatsverteilung

/-!
# Ärztegesetz 1998: Vollversammlung, Wahl, Briefwahl, Wahlrecht, Erweiterte Vollversammlung (§§ 74 bis 80c)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 74 (`NOR40071983`), § 75 (`NOR40190747`), § 75a (`NOR40190762`), § 75b (`NOR40260701`), § 75c (`NOR40190764`), § 76 (`NOR40071985`), § 77 (`NOR40190766`), § 78 (`NOR12142716`),
§ 79 (`NOR40071986`), § 80 (`NOR40150146`), § 80a (`NOR40071988`), § 80b (`NOR40150147`), § 80c (`NOR40071990`).

Zitate:
* **§ 75 Abs 4 ÄrzteG** (Auszug): „Die Stimme ist auch dann ungültig, wenn aus der Kennzeichnung des amtlichen Stimmzettels der Wille des Wählers nicht eindeutig erkennbar ist.“
* **§ 79 Abs 1 ÄrzteG** (Auszug): „zugleich die Zustimmung von zumindest einem Viertel der Mitglieder jeder Kurienversammlung erhält. Maßgeblich sind die abgegebenen gültigen Stimmen.“

## Rechtsprechung

RIS-Abfrage am 2. Jänner 2027 (`ris.py judikatur "ÄrzteG §N"`, Rechtssätze): zu §§ 74 bis 80c Justiz kein Treffer. VwGH: § 72 1 Treffer, § 75 81, § 77 12, § 79 32 (§§ 75 und 79 fast nur zum ÄrzteG 1984, dort Fondsbeiträge und Beschwerdeausschuss; die 20 neuesten gesehen); VfGH: § 72 1, § 75 7, § 77 3, § 79 2 (nur Rechtssatz-Überschriften eingeordnet; keine Aussage zur heutigen Wahlfassung übernommen).

* VfGH WIV1/2022 (2022-06-23): Nichtwahlberechtigte haben keine Anfechtungslegitimation gegen eine Kammerwahl (`anfechtungZulaessig`).
* VfGH WI-8/99 (2000-06-29): Die Wahl in die Vollversammlung ist nach Art 141 B-VG anfechtbar.
* VfGH WII1/2014 (2015-03-11): Die Streichung aus der Ärzteliste als Mandatsverlust war in der damaligen Fassung weder im ÄrzteG noch in der Wahlordnung ausdrücklich geregelt; heute gilt § 77 Abs 4 Z 3.

## Spannungen

### Viertel der Mitglieder oder der gültigen Stimmen

**Art:** Wortlaut. **Wortlaut:** § 79 Abs 1 und 2 verlangen die Zustimmung eines Viertels „der Mitglieder jeder Kurienversammlung“ und sagen danach „Maßgeblich sind die abgegebenen gültigen Stimmen“.
**Modell:** `gewaehltAlsPraesident` rechnet beide Lesarten (Viertel der Mitglieder, Viertel der gültigen Stimmen der Kurie); gehen sie auseinander, offen.

### Mindestmandate

**Art:** Wortlaut. **Wortlaut:** § 75b Abs 3 verlangt mindestens drei Mandate je Wahlkörper, Abs 4 verteilt rein nach d'Hondt und sagt nicht, wie das Minimum dann hergestellt wird.
**Modell:** Ergibt die Verteilung weniger als drei, gibt `mandatsverteilung` nichts aus.

### Neun Wochen „dazwischen“

**Art:** Wortlaut. **Wortlaut:** § 75b Abs 5 verlangt, dass zwischen Wahlausschreibung und Wahltag „ein Zeitraum von zumindest neun Wochen liegt“.
**Modell:** Ab 64 Tagen Abstand ja, unter 63 nein, bei genau 63 offen.

## Annahmen

* Die Fristenunterbrechung 2020 (COVID-19) bleibt außer Betracht: Gerechnet wird die Fassung am 1. Jänner 2027.
* Die Mandate nach d'Hondt rechnet `NRWO.Mandatsverteilung.dhondtListe`; bei gleicher Wahlzahl entscheidet das Los, dann gibt das Modul nichts aus.
* Sechs Monate Eintragung (§ 77 Abs 2 Z 2) werden als volle Monate eingegeben.
* § 77 Abs 2 in der Fassung BGBl. I Nr. 25/2017 gilt ab 1. Juli 2018 (§ 238 Abs 5), Abs 4 und 5 für Ereignisse ab den Wahlen 2017 (§ 238 Abs 3); früher offen.

## Nicht modelliert

Organisation der Wahlbehörden, Auflegung, Kundmachungen und Aufgabenkataloge.

* `@nicht-modelliert 10011138/p74/abs1/satz2: Festlegung der Zahl und Verteilung durch die Vollversammlung; die Zahl prüft kammerraeteZahlZulaessig`
* `@nicht-modelliert 10011138/p74/abs2/satz3: Ende der Funktionsperiode mit der Konstituierung, ohne Rechtsfolge für den Wähler`
* `@nicht-modelliert 10011138/p75/abs1: Pflicht zur Anordnung der Wahl, Organhandeln`
* `@nicht-modelliert 10011138/p75a/abs1/satz1: Bestellung der Wahlkommission`
* `@nicht-modelliert 10011138/p75a/abs1/satz2: Zusammensetzung`
* `@nicht-modelliert 10011138/p75a/abs1/z1-2: Zusammensetzung`
* `@nicht-modelliert 10011138/p75a/abs2: Ernennung durch die Landesregierung`
* `@nicht-modelliert 10011138/p75a/abs3/satz1: Ernennung durch den Kammervorstand`
* `@nicht-modelliert 10011138/p75a/abs3/z1-2: weitere Mitglieder und Ersatzmitglieder`
* `@nicht-modelliert 10011138/p75a/abs4: Kundmachung der Namen`
* `@nicht-modelliert 10011138/p75a/abs5/satz1: Aufgaben der Wahlkommission`
* `@nicht-modelliert 10011138/p75a/abs5/z1-16: einzelne Aufgaben, „insbesondere“`
* `@nicht-modelliert 10011138/p75a/abs6/satz1: getrennte Durchführung in Wien, Organisation`
* `@nicht-modelliert 10011138/p75a/abs6/z1-2: Gegenstände der Trennung`
* `@nicht-modelliert 10011138/p75a/abs6/s1/satz1: Zulassung der getrennten Durchführung in Wien`
* `@nicht-modelliert 10011138/p75a/abs6/s1/satz2: Teilwahlkommissionen`
* `@nicht-modelliert 10011138/p75a/abs6/s2: Zusammensetzung`
* `@nicht-modelliert 10011138/p75a/abs7/satz1: Ernennung durch die Landesregierung`
* `@nicht-modelliert 10011138/p75a/abs7/z1-2: Vorsitz und Stellvertretung`
* `@nicht-modelliert 10011138/p75a/abs7/s1: Vorsitz der Teilwahlkommissionen`
* `@nicht-modelliert 10011138/p75a/abs8/satz1: Ernennung durch den Kammervorstand`
* `@nicht-modelliert 10011138/p75a/abs8/z1: weitere Mitglieder`
* `@nicht-modelliert 10011138/p75a/abs8/z2/satz1-2: Ersatzmitglieder und Bestellvoraussetzung (Zugehörigkeit zum Wahlkörper)`
* `@nicht-modelliert 10011138/p75a/abs9: Kundmachung der Namen`
* `@nicht-modelliert 10011138/p75a/abs10: Aufgaben der Teilwahlkommissionen`
* `@nicht-modelliert 10011138/p75b/abs1: gesonderte Wahl je Kammer, Organisation`
* `@nicht-modelliert 10011138/p75b/abs2/s1: Zugehörigkeit nach der Eintragung zum Stichtag; die Eingaben von sektion sind auf den Stichtag bezogen`
* `@nicht-modelliert 10011138/p75b/abs6/satz1: Kundmachung der Wahlausschreibung`
* `@nicht-modelliert 10011138/p75b/abs6/satz2: Aufzählung des Inhalts, „insbesondere“`
* `@nicht-modelliert 10011138/p75b/abs6/z1-5: Inhalt der Ausschreibung`
* `@nicht-modelliert 10011138/p75b/abs6/z8-11: Inhalt der Ausschreibung; die Anforderungen an Wahlvorschläge rechnet wahlvorschlagVollstaendig`
* `@nicht-modelliert 10011138/p75b/abs7/satz1: Vorlage der Verzeichnisse durch die Kammer`
* `@nicht-modelliert 10011138/p75b/abs7/satz2: Auflegung der Wählerlisten`
* `@nicht-modelliert 10011138/p75b/abs7/satz3: Auskunftspflicht von Kammern und Dienstgebern`
* `@nicht-modelliert 10011138/p75b/abs7/satz4: Übermittlung an wahlwerbende Gruppen`
* `@nicht-modelliert 10011138/p75b/abs8/s1/satz2: Kundmachung der Wahlvorschläge`
* `@nicht-modelliert 10011138/p75b/abs9/z1-4: Inhalt der Sendung`
* `@nicht-modelliert 10011138/p75b/abs9/s1: Sendung per Einschreiben, Organhandeln`
* `@nicht-modelliert 10011138/p75b/abs10/satz1: Vorsorge für die Wahllokale`
* `@nicht-modelliert 10011138/p75b/abs10/satz3-4: Ablauf des Abstimmungsverfahrens, Wahlgrundsätze`
* `@nicht-modelliert 10011138/p75b/abs10/satz6: Schlusserklärung des Vorsitzenden`
* `@nicht-modelliert 10011138/p75b/abs10/satz7: Feststellungen zur Urne`
* `@nicht-modelliert 10011138/p75b/abs10/z1-3: Zählschritte`
* `@nicht-modelliert 10011138/p75b/abs10/s1/satz1-2: Feststellung des Abstimmungsergebnisses`
* `@nicht-modelliert 10011138/p75c/abs3/satz1: Sammlung der Kuverts durch den Vorsitzenden`
* `@nicht-modelliert 10011138/p75c/abs3/z1-2: Aufbewahrung`
* `@nicht-modelliert 10011138/p75c/abs3/s1: Aufbewahrung unter Verschluss`
* `@nicht-modelliert 10011138/p75c/abs4: Zeitpunkt der Auswertung`
* `@nicht-modelliert 10011138/p75c/abs5: Prüfung der Wählerliste, Ergebnis in Abs 6`
* `@nicht-modelliert 10011138/p75c/abs7/satz2-3: Vermerke in Verzeichnis und Liste`
* `@nicht-modelliert 10011138/p75c/abs8/satz1: Behandlung zugelassener Kuverts`
* `@nicht-modelliert 10011138/p75c/abs8/z1-3: Einwurf in die Urne und Ablage`
* `@nicht-modelliert 10011138/p76/t1/satz1: Verordnungsermächtigung Wahlordnung`
* `@nicht-modelliert 10011138/p76/t1/satz2: Inhalt der Wahlordnung`
* `@nicht-modelliert 10011138/p76/z1-6: Gegenstände der Wahlordnung`
* `@nicht-modelliert 10011138/p79/abs3/satz1: Öffentlichkeit für Kammerangehörige`
* `@nicht-modelliert 10011138/p79/abs3/satz2: Ausnahme durch Beschluss`
* `@nicht-modelliert 10011138/p79/abs7/satz1-2: Protokoll`
* `@nicht-modelliert 10011138/p80/t1/satz1: Aufgaben der Vollversammlung`
* `@nicht-modelliert 10011138/p80/z1-10: Aufgabenkatalog`
* `@nicht-modelliert 10011138/p80a/abs1/satz1: Zusammensetzung der Erweiterten Vollversammlung`
* `@nicht-modelliert 10011138/p80a/abs1/z1-2: Mitglieder, Zahl nach der Wahlordnung`
* `@nicht-modelliert 10011138/p80a/abs2: Anwendung der Vorschriften über die Vollversammlung; die Funktionen gelten auch dort`
* `@nicht-modelliert 10011138/p80b/z2-4: Aufgaben der Erweiterten Vollversammlung`
* `@nicht-modelliert 10011138/p80b/t1/satz1: Zuständigkeit im eigenen Wirkungsbereich`
* `@nicht-modelliert 10011138/p80c/t1: Vertrauensschutz bei Satzungsänderungen, Abwägung ohne Tatbestand`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 74 bis 80c ÄrzteG (Wahl, Briefwahl, Wahlrecht, Wählbarkeit, Mandate, Vollversammlung) | `aerzteg_waehlbar_in_ausbildung_ohne_wartezeit`, `aerzteg_vier_prozent_huerde`, `aerzteg_mandate_nach_dhondt`, `aerzteg_stimmzettel_im_rueckkuvert_zaehlt_nicht`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Kammerwahl

open AustrianLawLean.AerzteG.Kammerzugehoerigkeit
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Vollversammlung (§ 74) -/

/-- @key 10011138/p74/abs1/satz1, 10011138/p75b/abs3/z1
    § 74 Abs 1 und § 75b Abs 3 Z 1: mindestens zwölf und höchstens 100 Kammerräte. -/
def kammerraeteZahlZulaessig (n : Nat) : Bool := 12 ≤ n && n ≤ 100

/-- @key 10011138/p74/abs2/satz1
    § 74 Abs 2: fünf Jahre; die Funktionsperiode endet erst mit der Konstituierung der neuen Vollversammlung, auch wenn die fünf Jahre vorbei sind. -/
def nochImAmt (neuKonstituiert : Option Datum) (heute : Datum) : Bool :=
  match neuKonstituiert with
  | none => true
  | some k => Datum.lt heute k

/-- @key 10011138/p74/abs2/satz2
    § 74 Abs 2: Wahlrecht durch geheime und persönliche Abgabe der Stimme oder durch Übermittlung des Stimmzettels. -/
def wahlwegZulaessig (persoenlich geheim uebermittelt : Bool) : Bool := (persoenlich && geheim) || uebermittelt

/-- @key 10011138/p74/abs3/satz1, 10011138/p74/abs3/satz2, 10011138/p74/abs4
    § 74 Abs 3 und 4: Kein Nachteil aus der pflichtgemäßen Mandatsausübung; unselbständig Tätige erhalten die erforderliche Freizeit. Vom Vorstand bestellte Referenten sind Kammerräten gleich. -/
def freizeitZuGewaehren (kammerrat referent unselbstaendig erforderlich : Bool) : Bool :=
  (kammerrat || referent) && unselbstaendig && erforderlich

/-- § 74 Abs 3: Ein Nachteil wegen der pflichtgemäßen Ausübung ist unzulässig. -/
def nachteilUnzulaessig (kammerrat referent pflichtgemaess nachteilWegenMandat : Bool) : Wertung :=
  if (kammerrat || referent) && pflichtgemaess && nachteilWegenMandat then .ja else .offen

/-! ## Wahlkörper und Mandate (§§ 75, 75b) -/

/-- @key 10011138/p75/abs2/satz1, 10011138/p75/abs2/satz2, 10011138/p75b/abs2/satz1, 10011138/p75b/abs2/z1/satz1, 10011138/p75b/abs2/z1/lita, 10011138/p75b/abs2/z1/litb, 10011138/p75b/abs2/z1/litc, 10011138/p75b/abs2/z1/litd, 10011138/p75b/abs2/z2/satz1, 10011138/p75b/abs2/z2/lita, 10011138/p75b/abs2/z2/litb
    § 75b Abs 2: Wahlkörper sind die vier Sektionen, wenn die Kammer 3000 und mehr Angehörige hat oder die Satzung Sektionen vorsieht und sie gebildet wurden; sonst die zwei Kurien. -/
def wahlkoerperSindSektionen (angehoerige : Nat) (satzungSiehtVor gebildet : Bool) : Bool :=
  angehoerige ≥ 3000 || (satzungSiehtVor && gebildet)

/-- Die Wahlkörper: vier Sektionen oder zwei Kurien. -/
def wahlkoerperZahl (angehoerige : Nat) (satzungSiehtVor gebildet : Bool) : Nat :=
  if wahlkoerperSindSektionen angehoerige satzungSiehtVor gebildet then 4 else 2

/-- Die Mandate der Wahlkörper nach d'Hondt aus den Zahlen der Wahlberechtigten; `none` bei Losentscheid. -/
def dhondtMitLos (zahlen : List Nat) (mandate : Nat) : Option (List Nat) :=
  let z := fun i => zahlen.getD i 0
  let v := AustrianLawLean.NRWO.Mandatsverteilung.dhondtListe zahlen.length mandate z
  let n := zahlen.length
  let los := (List.range n).any fun i => (List.range n).any fun j =>
    i != j && v.getD i 0 > 0 && z i > 0 && z j * v.getD i 0 == z i * (v.getD j 0 + 1)
  if los then none else some v

/-- @key 10011138/p75b/abs3/satz1, 10011138/p75b/abs3/z2, 10011138/p75b/abs3/s1/satz1, 10011138/p75b/abs3/s1/satz2, 10011138/p75b/abs4/satz1, 10011138/p75b/abs4/z1/satz1, 10011138/p75b/abs4/z1/satz2, 10011138/p75b/abs4/z2, 10011138/p75b/abs4/z3, 10011138/p75b/abs4/s1
    § 75b Abs 3 und 4: Mandate je Wahlkörper nach der Mandatszahl, mindestens drei je Wahlkörper; sind Sektionen Wahlkörper, ist je Kurie mit den Kurienmandaten zu rechnen (Aufruf je Kurie). Ein Los oder ein verfehltes Minimum liefert nichts. -/
def mandatsverteilung (wahlberechtigte : List Nat) (mandate : Nat) : Option (List Nat) :=
  match dhondtMitLos wahlberechtigte mandate with
  | some v => if v.all (fun m => 3 ≤ m) then some v else none
  | none => none

/-- @key 10011138/p75/abs3/satz1, 10011138/p75/abs3/satz2, 10011138/p75/abs3/satz3
    § 75 Abs 3: schriftlich, höchstens doppelt so viele Namen wie wählbare Kammerräte; Unterschriften: bei Kandidatur in allen Wahlkörpern mindestens halb so viele wie Kammerräte insgesamt, sonst mindestens so viele, wie im Wahlkörper zu wählen sind. -/
def wahlvorschlagZulaessig (schriftlich kandidiertUeberall : Bool) (namen mandateImWahlkoerper mandateGesamt unterschriften : Nat) : Bool :=
  schriftlich && namen ≤ 2 * mandateImWahlkoerper &&
    (if kandidiertUeberall then mandateGesamt ≤ 2 * unterschriften else mandateImWahlkoerper ≤ unterschriften)

/-- @key 10011138/p75b/abs8/satz1, 10011138/p75b/abs8/z1, 10011138/p75b/abs8/z2, 10011138/p75b/abs8/z3, 10011138/p75b/abs8/z4, 10011138/p75b/abs8/z5, 10011138/p75b/abs8/s1/satz1
    § 75b Abs 8: unterscheidbare Bezeichnung, Kurzbezeichnung höchstens fünf Buchstaben, Namen, unterschriebene Zustimmungserklärungen im Original, Zustellungsbevollmächtigter, Unterstützungserklärungen; keine Koppelung. -/
def wahlvorschlagVollstaendig (bezeichnungUnterscheidbar : Bool) (kurzbuchstaben : Nat) (namen zustimmungenOriginal bevollmaechtigter unterstuetzungen gekoppelt : Bool) : Bool :=
  bezeichnungUnterscheidbar && kurzbuchstaben ≤ 5 && namen && zustimmungenOriginal && bevollmaechtigter && unterstuetzungen && !gekoppelt

/-! ## Termine (§§ 75 Abs 5, 75b Abs 5, 6, 9, 10) -/

/-- @key 10011138/p75b/abs5
    § 75b Abs 5: zwischen Wahlausschreibung und (erstem) Wahltag mindestens neun Wochen. -/
def wochenAbstandGewahrt (ausschreibung ersterWahltag : Datum) : Wertung :=
  if ausschreibung.toTag + 64 ≤ ersterWahltag.toTag then .ja
  else if ausschreibung.toTag + 63 = ersterWahltag.toTag then .offen
  else .nein

/-- @key 10011138/p75b/abs6/z6
    § 75b Abs 6 Z 6: Einsprüche gegen die Wählerlisten binnen zwei Wochen ab dem ersten Tag der Auflegung, verspätete bleiben unberücksichtigt. -/
def einspruchRechtzeitig (ersteAuflage einspruch : Datum) : Wertung :=
  if Datum.lt einspruch ersteAuflage then .offen
  else rechtzeitigMitOderOhneVerschiebung (ersteAuflage.plusTage 14) einspruch

/-- @key 10011138/p75b/abs6/z7
    § 75b Abs 6 Z 7: Wahlvorschläge spätestens am 35. Tag vor dem (ersten) Wahltag bis 12 Uhr. -/
def wahlvorschlagRechtzeitig (ersterWahltag eingang : Datum) (minute : Nat) : Bool :=
  eingang.toTag + 35 < ersterWahltag.toTag || (eingang.toTag + 35 = ersterWahltag.toTag && minute ≤ 720)

/-- @key 10011138/p75b/abs9/satz1
    § 75b Abs 9: Die Unterlagen müssen so rechtzeitig kommen, dass die wahlberechtigte Person sie spätestens am siebenten Tag vor dem (ersten) Wahltag haben kann. -/
def unterlagenRechtzeitig (ersterWahltag besitzMoeglich : Datum) : Bool := besitzMoeglich.toTag + 7 ≤ ersterWahltag.toTag

/-- @key 10011138/p75b/abs10/satz2
    § 75b Abs 10: Wahl an einem, zwei oder drei Tagen. -/
def wahltageZulaessig (tage : Nat) : Bool := 1 ≤ tage && tage ≤ 3

/-- @key 10011138/p75/abs5
    § 75 Abs 5: Anfechtung beim VfGH binnen zwei Wochen nach Kundmachung des Ergebnisses durch eine wahlwerbende Gruppe. Für andere Antragsteller (Art 141 B-VG) offen. -/
def anfechtungZulaessig (wahlwerbendeGruppe : Bool) (kundmachung antrag : Datum) : Wertung :=
  if !wahlwerbendeGruppe then .offen
  else if Datum.lt antrag kundmachung then .offen
  else rechtzeitigMitOderOhneVerschiebung (kundmachung.plusTage 14) antrag

/-- @key 10011138/p75b/abs7/satz5
    § 75b Abs 7: Ab der ersten Auflegung darf die Wählerliste außer durch Berichtigung der Kommission nur auf berechtigte Beeinspruchung geändert werden. -/
def waehlerlistenAenderungZulaessig (nachErsterAuflage berichtigungKommission berechtigteBeeinspruchung : Bool) : Wertung :=
  if !nachErsterAuflage then .offen else .ofBool (berichtigungKommission || berechtigteBeeinspruchung)

/-! ## Stimmen und Briefwahl (§§ 75 Abs 4, 75c) -/

/-- @key 10011138/p75/abs4/satz1, 10011138/p75/abs4/satz2, 10011138/p75/abs4/satz3, 10011138/p75/abs4/satz4, 10011138/p75b/abs10/satz5
    § 75 Abs 4: Stimmabgabe mit amtlichem Stimmzettel im amtlichen Kuvert; ein anderer Zettel oder ein nicht eindeutig erkennbarer Wille macht die Stimme ungültig. Für ein anderes Kuvert bei persönlicher Abgabe nennt das Gesetz keine Folge (offen); bei der Briefwahl schließt es aus (`behandlung`). -/
def stimmeGueltig (amtlicherStimmzettel amtlichesKuvert : Bool) (willeEindeutig : Wertung) : Wertung :=
  if !amtlicherStimmzettel then .nein
  else if amtlichesKuvert then willeEindeutig else willeEindeutig.und .offen

/-- Ein Briefwahlkuvert. -/
structure Rueckkuvert where
  /-- Eingelangt bis zum Ende der Stimmabgabezeit. -/
  rechtzeitig : Bool
  /-- Nach Ende der Zeit, aber noch am Wahltag eingelangt. -/
  nochAmWahltag : Bool
  /-- Amtliches Wahlkuvert und Rückkuvert verwendet. -/
  amtlicheKuverts : Bool
  /-- Vermerke oder Zeichen auf dem Wahlkuvert. -/
  zeichen : Bool
  /-- Geänderter Absender, der Zweifel an der Identität weckt. -/
  absenderZweifel : Bool
  /-- Name in der Wählerliste. -/
  inListe : Bool
  /-- Name schon abgestrichen (Stimme bereits abgegeben). -/
  abgestrichen : Bool
  /-- Stimmzettel direkt im Rückkuvert statt im Wahlkuvert. -/
  zettelLose : Bool
  deriving DecidableEq, Repr

/-- Was mit dem Briefwahlkuvert geschieht. -/
inductive Behandlung where
  /-- Das Wahlkuvert kommt in die Urne. -/
  | inDieUrne
  /-- Von der Wahl ausgeschlossen, zum Wahlakt. -/
  | ausgeschlossen
  /-- „Zu spät eingelangt“, ungeöffnet zum Wahlakt. -/
  | zuSpaet
  /-- Ungeöffnet vernichtet (nach Ablauf des Wahltages). -/
  | vernichtet
  deriving DecidableEq, Repr

/-- @key 10011138/p75c/abs6/satz1, 10011138/p75c/abs6/satz2, 10011138/p75c/abs9/satz1, 10011138/p75c/abs9/z1, 10011138/p75c/abs9/z2, 10011138/p75c/abs9/z3, 10011138/p75c/abs10/satz1, 10011138/p75c/abs10/z1, 10011138/p75c/abs10/z2, 10011138/p75c/abs10/z3, 10011138/p75c/abs10/s1/satz1, 10011138/p75c/abs12/satz1, 10011138/p75c/abs12/satz2, 10011138/p75c/abs7/satz1
    § 75c: Wohin das Briefwahlkuvert kommt. Liegt der Stimmzettel lose im Rückkuvert, wird er vernichtet; ein vorhandenes Wahlkuvert kommt trotzdem in die Urne (Abs 9 Z 2), die Stimme zählt nicht (`briefstimmeZaehlt`). -/
def behandlung (k : Rueckkuvert) : Behandlung :=
  if !k.rechtzeitig then (if k.nochAmWahltag then .zuSpaet else .vernichtet)
  else if !k.inListe || k.abgestrichen then .ausgeschlossen
  else if !k.amtlicheKuverts || k.zeichen || k.absenderZweifel then .ausgeschlossen
  else .inDieUrne

/-- Ob eine rechtzeitig per Brief abgegebene Stimme überhaupt ins Abstimmungsergebnis kommt. -/
def briefstimmeZaehlt (k : Rueckkuvert) : Bool := behandlung k == .inDieUrne && !k.zettelLose

/-- @key 10011138/p75c/abs1/satz1, 10011138/p75c/abs1/satz2, 10011138/p75c/abs2
    § 75c Abs 1 und 2: amtliches Wahlkuvert im vorbedruckten Rückkuvert, persönlich, durch Boten oder rechtzeitig per Post; die Übermittlung auf Gefahr des Wählers. -/
def postlaufRisikoBeimWaehler (briefwahl rechtzeitigEingelangt : Bool) : Wertung :=
  if briefwahl && !rechtzeitigEingelangt then .ja else .offen

/-- @key 10011138/p75c/abs11
    § 75c Abs 11: Bei Zweifeln über den Einwurf entscheidet die Wahlkommission. -/
def kommissionEntscheidet (zweifel : Bool) (entscheidung : Option Bool) : Wertung :=
  if !zweifel then .offen else match entscheidung with
    | some b => .ofBool b
    | none => .offen

/-- @key 10011138/p75c/abs6/satz3
    § 75c Abs 6: Der Vorgang wird in der Niederschrift vermerkt, wenn das Kuvert nicht in die Liste passt. -/
def niederschriftVermerk (k : Rueckkuvert) : Bool := behandlung k == .ausgeschlossen

/-- @key 10011138/p75c/abs10/s1/satz2, 10011138/p75c/abs12/satz2
    Aus dem Wahlakt: Ausgeschlossene und verspätete Kuverts werden vermerkt. -/
def zumWahlakt (k : Rueckkuvert) : Bool := behandlung k == .ausgeschlossen || behandlung k == .zuSpaet

/-! ## Wahlrecht, Wählbarkeit, Mandatsverlust (§ 77) -/

/-- @key 10011138/p77/abs1
    § 77 Abs 1: wahlberechtigt sind alle ordentlichen Kammerangehörigen. -/
def wahlberechtigt (p : Person) : Bool := ordentlich p

/-- § 77 Abs 2 in der Fassung BGBl. I Nr. 25/2017 gilt ab 1. Juli 2018 (§ 238 Abs 5). -/
def waehlbarkeitStichtag : Datum := ⟨2018, 7, 1⟩

/-- @key 10011138/p77/abs2/satz1, 10011138/p77/abs2/z1, 10011138/p77/abs2/z2
    § 77 Abs 2: wählbar sind Wahlberechtigte, die zum Wahlstichtag als Ärzte in Ausbildung in der Ärzteliste des Bereichs stehen, sonst solche, die in den letzten zwei Jahren vor dem Stichtag insgesamt mindestens sechs Monate und zum Stichtag eingetragen waren. -/
def waehlbar (stichtag : Datum) (p : Person) (inAusbildung eingetragenAmStichtag : Bool) (monateInZweiJahren : Nat) : Wertung :=
  if Datum.lt stichtag waehlbarkeitStichtag then .offen
  else .ofBool (wahlberechtigt p && eingetragenAmStichtag && (inAusbildung || 6 ≤ monateInZweiJahren))

/-- @key 10011138/p77/abs3/satz1, 10011138/p77/abs3/satz2
    § 77 Abs 3: Gruppen unter vier von hundert der gültigen Stimmen des Wahlkörpers gelten als nicht gewählt; ihre Stimmen scheiden aus. -/
def huerdeErreicht (stimmen gueltigGesamt : Nat) : Bool := gueltigGesamt > 0 && stimmen ≤ gueltigGesamt && 4 * gueltigGesamt ≤ 100 * stimmen

/-- Die Stimmen, die in die Mandatsermittlung eingehen (Gruppen unter der Hürde auf null). -/
def stimmenNachHuerde (stimmen : List Nat) (gueltigGesamt : Nat) : List Nat :=
  stimmen.map (fun s => if huerdeErreicht s gueltigGesamt then s else 0)

/-- @key 10011138/p75b/abs11/satz1, 10011138/p75b/abs11/satz2, 10011138/p75b/abs11/z1/satz1, 10011138/p75b/abs11/z1/satz2, 10011138/p75b/abs11/z2, 10011138/p75b/abs11/z3
    § 75b Abs 11: Mandate der wahlwerbenden Gruppen nach der Wahlzahl (d'Hondt), nach der 4-Prozent-Hürde des § 77 Abs 3; Los gibt nichts aus. -/
def gruppenMandate (stimmen : List Nat) (mandate : Nat) : Option (List Nat) :=
  dhondtMitLos (stimmenNachHuerde stimmen stimmen.sum) mandate

/-- @key 10011138/p75b/abs11/s1
    § 75b Abs 11: Die Mandate gehen in der Reihenfolge der Nennung an die Wahlwerber. -/
def mandatAnStelle (mandateDerGruppe stelleAufListe : Nat) : Bool := 1 ≤ stelleAufListe && stelleAufListe ≤ mandateDerGruppe

/-- Gründe des Mandatsverlusts (§ 77 Abs 4). -/
inductive Verlustgrund where
  /-- Z 1: rechtskräftig verurteilt wegen vorsätzlicher Taten zu einer Freiheitsstrafe. -/
  | verurteilung (rechtskraeftig vorsaetzlich : Bool) (strafeMonate zusatzTage : Nat)
  /-- Z 2: den Beruf nicht im Bereich der Wahlkammer ausgeübt. -/
  | nichtausuebung (monate : Nat)
  /-- Z 3: nachträglich gestrichen, sodass zum Wahlstichtag keine Mitgliedschaft bestand. -/
  | streichung (keineMitgliedschaftZumStichtag : Bool)
  deriving DecidableEq, Repr

/-- @key 10011138/p77/abs4/satz1, 10011138/p77/abs4/z1, 10011138/p77/abs4/z2, 10011138/p77/abs4/z3
    § 77 Abs 4 (erstmals für Ereignisse ab den Wahlen 2017, § 238 Abs 3): Mandatsverlust; ältere Ereignisse offen. `strafeMonate` und `zusatzTage` sind die verhängte Strafe, ob bedingt oder unbedingt ist gleich. -/
def mandatVerloren (jahr : Nat) (g : Verlustgrund) : Wertung :=
  if jahr < 2017 then .offen
  else match g with
    | .verurteilung r v m t => .ofBool (r && v && (7 ≤ m || (m = 6 && 1 ≤ t)))
    | .nichtausuebung m => .ofBool (30 ≤ m)
    | .streichung k => .ofBool k

/-- @key 10011138/p77/abs5/satz1, 10011138/p77/abs5/satz2
    § 77 Abs 5: Nicht gewählte Wahlwerber rücken in der Reihenfolge nach; ist die Liste erschöpft, bleibt das Mandat frei. Ergibt die Stelle auf der Liste (1-basiert) oder nichts. -/
def nachruecker (listenlaenge mandate bereitsNachgerueckt : Nat) : Option Nat :=
  let stelle := mandate + bereitsNachgerueckt + 1
  if stelle ≤ listenlaenge then some stelle else none

/-! ## Sitzungen (§§ 78, 79, 80b) -/

/-- @key 10011138/p78/abs1/satz1
    § 78 Abs 1: erste Sitzung spätestens acht Wochen nach der Wahl. -/
def eroeffnungRechtzeitig (wahl sitzung : Datum) : Bool := wahl.toTag ≤ sitzung.toTag && sitzung.toTag ≤ wahl.toTag + 56

/-- @key 10011138/p78/abs2/satz1
    § 78 Abs 2: mindestens zweimal jährlich, im ersten und im zweiten Halbjahr. -/
def halbjahresSitzungenErfuellt (ersteshalbjahr zweitesHalbjahr : Bool) : Bool := ersteshalbjahr && zweitesHalbjahr

/-- @key 10011138/p78/abs2/satz2, 10011138/p78/abs2/satz4
    § 78 Abs 2: außerordentliche Vollversammlung, wenn mindestens ein Drittel der Kammerräte oder alle Kammerräte einer Kurienversammlung sie schriftlich mit Grund verlangen; der Präsident kann jederzeit einberufen. -/
def ausserordentlicheEinzuberufen (verlangende gesamt : Nat) (alleEinerKurie schriftlich mitGrund : Bool) : Bool :=
  schriftlich && mitGrund && ((0 < gesamt && gesamt ≤ 3 * verlangende && verlangende ≤ gesamt) || alleEinerKurie)

/-- Der Präsident darf von sich aus jederzeit einberufen. -/
def praesidentDarfEinberufen (istPraesident : Bool) : Wertung := if istPraesident then .ja else .offen

/-- @key 10011138/p78/abs2/satz3
    § 78 Abs 2: abzuhalten binnen drei Wochen nach Eingang des Antrags. -/
def ausserordentlicheRechtzeitig (eingang sitzung : Datum) : Wertung :=
  if Datum.lt sitzung eingang then .offen
  else rechtzeitigMitOderOhneVerschiebung (eingang.plusTage 21) sitzung

/-- @key 10011138/p78/abs1/satz2
    § 78 Abs 1: Bis zur Wahl des neuen Präsidenten leitet die einberufende Person. -/
def einberuferLeitet (praesidentGewaehlt : Bool) : Wertung := if !praesidentGewaehlt then .ja else .nein

/-- Stimmen einer Kurie bei einer Wahl oder Abwahl. -/
structure Kurienstimme where
  /-- Mitglieder der Kurienversammlung. -/
  mitglieder : Nat
  /-- Abgegebene gültige Stimmen dieser Kurie. -/
  gueltig : Nat
  /-- Zustimmende unter ihnen. -/
  ja : Nat
  deriving DecidableEq, Repr

/-- Ein Viertel der Kurie nach beiden Lesarten. -/
def viertelDerKurie (k : Kurienstimme) : Wertung :=
  let a := k.mitglieder ≤ 4 * k.ja
  let b := 0 < k.gueltig && k.gueltig ≤ 4 * k.ja
  if a && b then .ja else if !a && !b then .nein else .offen

/-- @key 10011138/p79/abs1/satz1, 10011138/p79/abs1/satz2, 10011138/p79/abs1/z1, 10011138/p79/abs1/z2/satz1, 10011138/p79/abs1/z2/satz2, 10011138/p79/abs1/s1
    § 79 Abs 1: absolute Mehrheit der gültigen Stimmen und zugleich Zustimmung eines Viertels jeder Kurie; sonst wird wiederholt. -/
def gewaehltAlsPraesident (gueltig ja : Nat) (angestellte niedergelassene : Kurienstimme) : Wertung :=
  if !(ja ≤ gueltig && gueltig < 2 * ja) then .nein
  else (viertelDerKurie angestellte).und (viertelDerKurie niedergelassene)

/-- @key 10011138/p79/abs2/satz1, 10011138/p79/abs2/satz2, 10011138/p79/abs2/z1, 10011138/p79/abs2/z2/satz1, 10011138/p79/abs2/z2/satz2, 10011138/p79/abs2/s1
    § 79 Abs 2: zusätzlicher Vizepräsident nur bei Satzungsregelung, aus der anderen Kurie, mit denselben Mehrheiten. -/
def gewaehltAlsVize (satzungSiehtVor : Bool) (kandidat praesident : Kurie) (gueltig ja : Nat) (angestellte niedergelassene : Kurienstimme) : Wertung :=
  if !zusaetzlicherVizeWaehlbar satzungSiehtVor kandidat praesident then .nein
  else gewaehltAlsPraesident gueltig ja angestellte niedergelassene

/-- @key 10011138/p79/abs4/satz2
    § 79 Abs 4: Tagesordnung spätestens zwei Wochen vor Sitzungsbeginn schriftlich mit der Einladung (ordentliche Vollversammlung). -/
def einladungRechtzeitig (versand sitzung : Datum) (schriftlich : Bool) : Bool := schriftlich && versand.toTag + 14 ≤ sitzung.toTag

/-- @key 10011138/p79/abs4/satz1
    § 79 Abs 4: Die Tagesordnung bestimmt der Präsident. -/
def tagesordnungBestimmt (istPraesident : Bool) : Wertung := if istPraesident then .ja else .offen

/-- @key 10011138/p79/abs4/satz3
    § 79 Abs 4: Angelegenheiten des § 80, außer Anträge auf Auflösung, dürfen ohne Bekanntmachung verhandelt werden, wenn sie dringlich erklärt sind. -/
def ohneBekanntmachungZulaessig (angelegenheit80 dringlichBeschlossen aufloesungsantrag : Bool) : Wertung :=
  if aufloesungsantrag then .nein else if angelegenheit80 && dringlichBeschlossen then .ja else .offen

/-- Eine Abstimmung in Sitzung. -/
structure Abstimmung where
  /-- Mitglieder des Organs. -/
  mitglieder : Nat
  /-- Anwesende. -/
  anwesende : Nat
  /-- Gültige Ja-Stimmen. -/
  ja : Nat
  /-- Gültige Nein-Stimmen (Enthaltungen, leere und ungültige zählen nicht). -/
  nein : Nat
  /-- Geheime Abstimmung. -/
  geheim : Bool
  /-- Der Vorsitzende hat mit Ja gestimmt. -/
  vorsitzJa : Bool
  deriving DecidableEq, Repr

/-- Beschlussfähig, wenn mindestens die Hälfte anwesend ist. -/
def beschlussfaehig (a : Abstimmung) : Bool := a.mitglieder ≤ 2 * a.anwesende && a.anwesende ≤ a.mitglieder

/-- @key 10011138/p79/abs5/satz1, 10011138/p79/abs5/satz2, 10011138/p79/abs5/satz3, 10011138/p79/abs5/satz4, 10011138/p79/abs5/satz5
    § 79 Abs 5: beschlussfähig mit der Hälfte; absolute Mehrheit der gültigen Stimmen; bei Gleichstand gilt die Meinung des Vorsitzenden, außer bei geheimer Abstimmung. -/
def angenommen (a : Abstimmung) : Bool :=
  beschlussfaehig a && (a.nein < a.ja || (a.ja = a.nein && 0 < a.ja && !a.geheim && a.vorsitzJa))

/-- @key 10011138/p79/abs6/satz1, 10011138/p79/abs6/satz2
    § 79 Abs 6: Auflösung mit zwei Dritteln der gültigen Stimmen, mindestens die Hälfte anwesend, Antrag von mindestens einem Viertel der Mitglieder. -/
def aufloesungBeschlossen (a : Abstimmung) (antragsteller : Nat) : Bool :=
  beschlussfaehig a && a.mitglieder ≤ 4 * antragsteller && 0 < a.ja && 2 * (a.ja + a.nein) ≤ 3 * a.ja

/-- @key 10011138/p80b/z1
    § 80b Z 1: Erlassung und Änderung der Wohlfahrtsfonds-Satzung mit zwei Dritteln bei Anwesenheit von mindestens zwei Dritteln der Mitglieder. -/
def satzungswfBeschlossen (a : Abstimmung) : Bool :=
  2 * a.mitglieder ≤ 3 * a.anwesende && a.anwesende ≤ a.mitglieder && 0 < a.ja && 2 * (a.ja + a.nein) ≤ 3 * a.ja

/-! ## Sätze und Beispiele -/

/-- Ärzte in Ausbildung brauchen keine sechs Monate, andere schon. -/
theorem aerzteg_waehlbar_in_ausbildung_ohne_wartezeit :
    waehlbar ⟨2027, 1, 1⟩ muster true true 0 = .ja ∧ waehlbar ⟨2027, 1, 1⟩ muster false true 5 = .nein ∧
    waehlbar ⟨2027, 1, 1⟩ muster false true 6 = .ja := by decide

/-- Vier von hundert sind genug, weniger nicht. -/
theorem aerzteg_vier_prozent_huerde :
    huerdeErreicht 4 100 = true ∧ huerdeErreicht 3 100 = false ∧ stimmenNachHuerde [96, 4] 100 = [96, 4] ∧
    stimmenNachHuerde [97, 3] 100 = [97, 0] := by decide

/-- D'Hondt über Gruppen, die Gruppe unter der Hürde bekommt nichts. -/
theorem aerzteg_mandate_nach_dhondt : gruppenMandate [600, 380, 20] 7 = some [4, 3, 0] := by decide

/-- Ein Stimmzettel lose im Rückkuvert zählt nicht, auch wenn alles andere passt. -/
theorem aerzteg_stimmzettel_im_rueckkuvert_zaehlt_nicht :
    briefstimmeZaehlt ⟨true, false, true, false, false, true, false, false⟩ = true ∧
    briefstimmeZaehlt ⟨true, false, true, false, false, true, false, true⟩ = false := by decide

example : kammerraeteZahlZulaessig 11 = false ∧ kammerraeteZahlZulaessig 12 = true ∧ kammerraeteZahlZulaessig 100 = true ∧
    kammerraeteZahlZulaessig 101 = false := by decide
example : nochImAmt none ⟨2027, 1, 1⟩ = true ∧ nochImAmt (some ⟨2027, 3, 1⟩) ⟨2027, 2, 28⟩ = true ∧
    nochImAmt (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = false := by decide
example : wahlwegZulaessig true true false = true ∧ wahlwegZulaessig true false false = false ∧ wahlwegZulaessig false false true = true ∧
    wahlwegZulaessig false true false = false := by decide
example : freizeitZuGewaehren true false true true = true ∧ freizeitZuGewaehren false true true true = true ∧
    freizeitZuGewaehren false false true true = false ∧ freizeitZuGewaehren true false false true = false ∧
    freizeitZuGewaehren true false true false = false := by decide
example : nachteilUnzulaessig true false true true = .ja ∧ nachteilUnzulaessig false true true true = .ja ∧
    nachteilUnzulaessig false false true true = .offen ∧ nachteilUnzulaessig true false false true = .offen ∧
    nachteilUnzulaessig true false true false = .offen := by decide
example : wahlkoerperZahl 3000 false false = 4 ∧ wahlkoerperZahl 2999 false false = 2 ∧ wahlkoerperZahl 100 true true = 4 ∧
    wahlkoerperZahl 100 true false = 2 ∧ wahlkoerperZahl 100 false true = 2 := by decide
example : mandatsverteilung [900, 500] 12 = some [8, 4] ∧ mandatsverteilung [1000, 100] 12 = none ∧ mandatsverteilung [600, 600] 13 = none := by decide
example : gruppenMandate [500, 500] 3 = none := by decide
example : wahlvorschlagZulaessig true true 24 12 12 6 = true ∧ wahlvorschlagZulaessig true true 24 12 13 6 = false ∧
    wahlvorschlagZulaessig true true 25 12 12 6 = false ∧ wahlvorschlagZulaessig true false 10 5 12 5 = true ∧
    wahlvorschlagZulaessig true false 10 5 12 4 = false ∧ wahlvorschlagZulaessig false true 24 12 12 6 = false := by decide
example : wahlvorschlagVollstaendig true 5 true true true true false = true ∧ wahlvorschlagVollstaendig true 6 true true true true false = false ∧
    wahlvorschlagVollstaendig false 5 true true true true false = false ∧ wahlvorschlagVollstaendig true 5 false true true true false = false ∧
    wahlvorschlagVollstaendig true 5 true false true true false = false ∧ wahlvorschlagVollstaendig true 5 true true false true false = false ∧
    wahlvorschlagVollstaendig true 5 true true true false false = false ∧ wahlvorschlagVollstaendig true 5 true true true true true = false := by decide
-- Ausschreibung 1. März 2027: 63 Tage später ist der 3. Mai.
example : wochenAbstandGewahrt ⟨2027, 3, 1⟩ ⟨2027, 5, 4⟩ = .ja ∧ wochenAbstandGewahrt ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ = .offen ∧
    wochenAbstandGewahrt ⟨2027, 3, 1⟩ ⟨2027, 5, 2⟩ = .nein := by decide +kernel
example : einspruchRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ einspruchRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    einspruchRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel
example : wahlvorschlagRechtzeitig ⟨2027, 5, 10⟩ ⟨2027, 4, 5⟩ 720 = true ∧ wahlvorschlagRechtzeitig ⟨2027, 5, 10⟩ ⟨2027, 4, 5⟩ 721 = false ∧
    wahlvorschlagRechtzeitig ⟨2027, 5, 10⟩ ⟨2027, 4, 4⟩ 1000 = true ∧ wahlvorschlagRechtzeitig ⟨2027, 5, 10⟩ ⟨2027, 4, 6⟩ 0 = false := by decide +kernel
example : unterlagenRechtzeitig ⟨2027, 5, 10⟩ ⟨2027, 5, 3⟩ = true ∧ unterlagenRechtzeitig ⟨2027, 5, 10⟩ ⟨2027, 5, 4⟩ = false := by decide +kernel
example : wahltageZulaessig 0 = false ∧ wahltageZulaessig 1 = true ∧ wahltageZulaessig 3 = true ∧ wahltageZulaessig 4 = false := by decide
example : anfechtungZulaessig true ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ anfechtungZulaessig true ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    anfechtungZulaessig false ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .offen ∧ anfechtungZulaessig true ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel
example : waehlerlistenAenderungZulaessig true false false = .nein ∧ waehlerlistenAenderungZulaessig true true false = .ja ∧
    waehlerlistenAenderungZulaessig true false true = .ja ∧ waehlerlistenAenderungZulaessig false false false = .offen := by decide
example : stimmeGueltig true true .ja = .ja ∧ stimmeGueltig false true .ja = .nein ∧ stimmeGueltig true false .ja = .offen ∧ stimmeGueltig true false .nein = .nein ∧
    stimmeGueltig true true .nein = .nein ∧ stimmeGueltig true true .offen = .offen := by decide
def gutesKuvert : Rueckkuvert := ⟨true, false, true, false, false, true, false, false⟩
example : behandlung gutesKuvert = .inDieUrne ∧ behandlung { gutesKuvert with rechtzeitig := false, nochAmWahltag := true } = .zuSpaet ∧
    behandlung { gutesKuvert with rechtzeitig := false } = .vernichtet ∧ behandlung { gutesKuvert with inListe := false } = .ausgeschlossen ∧
    behandlung { gutesKuvert with abgestrichen := true } = .ausgeschlossen ∧ behandlung { gutesKuvert with amtlicheKuverts := false } = .ausgeschlossen ∧
    behandlung { gutesKuvert with zeichen := true } = .ausgeschlossen ∧ behandlung { gutesKuvert with absenderZweifel := true } = .ausgeschlossen ∧
    behandlung { gutesKuvert with zettelLose := true } = .inDieUrne ∧ briefstimmeZaehlt { gutesKuvert with zeichen := true } = false := by decide
example : niederschriftVermerk { gutesKuvert with abgestrichen := true } = true ∧ niederschriftVermerk gutesKuvert = false ∧
    zumWahlakt { gutesKuvert with rechtzeitig := false, nochAmWahltag := true } = true ∧ zumWahlakt { gutesKuvert with inListe := false } = true ∧
    zumWahlakt gutesKuvert = false ∧ zumWahlakt { gutesKuvert with rechtzeitig := false } = false := by decide
example : postlaufRisikoBeimWaehler true false = .ja ∧ postlaufRisikoBeimWaehler true true = .offen ∧ postlaufRisikoBeimWaehler false false = .offen := by decide
example : kommissionEntscheidet true (some true) = .ja ∧ kommissionEntscheidet true (some false) = .nein ∧ kommissionEntscheidet true none = .offen ∧
    kommissionEntscheidet false (some true) = .offen := by decide
example : wahlberechtigt muster = true ∧ wahlberechtigt { muster with uebtImBereich := false } = false := by decide
example : waehlbar ⟨2018, 6, 30⟩ muster true true 0 = .offen ∧ waehlbar ⟨2018, 7, 1⟩ muster true true 0 = .ja ∧
    waehlbar ⟨2027, 1, 1⟩ muster true false 12 = .nein ∧ waehlbar ⟨2027, 1, 1⟩ { muster with uebtImBereich := false } true true 12 = .nein := by decide
example : huerdeErreicht 5 4 = false ∧ huerdeErreicht 1 0 = false := by decide
example : mandatAnStelle 4 4 = true ∧ mandatAnStelle 4 5 = false ∧ mandatAnStelle 4 0 = false ∧ mandatAnStelle 4 1 = true := by decide
example : mandatVerloren 2027 (.verurteilung true true 7 0) = .ja ∧ mandatVerloren 2027 (.verurteilung true true 6 0) = .nein ∧
    mandatVerloren 2027 (.verurteilung true true 6 1) = .ja ∧ mandatVerloren 2027 (.verurteilung false true 12 0) = .nein ∧
    mandatVerloren 2027 (.verurteilung true false 12 0) = .nein ∧ mandatVerloren 2027 (.nichtausuebung 30) = .ja ∧
    mandatVerloren 2027 (.nichtausuebung 29) = .nein ∧ mandatVerloren 2027 (.streichung true) = .ja ∧
    mandatVerloren 2027 (.streichung false) = .nein ∧ mandatVerloren 2016 (.streichung true) = .offen ∧ mandatVerloren 2017 (.streichung true) = .ja := by decide
example : nachruecker 10 4 0 = some 5 ∧ nachruecker 5 4 0 = some 5 ∧ nachruecker 5 4 1 = none ∧ nachruecker 4 4 0 = none := by decide
example : eroeffnungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = true ∧ eroeffnungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = false ∧
    eroeffnungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = false := by decide +kernel
example : halbjahresSitzungenErfuellt true true = true ∧ halbjahresSitzungenErfuellt true false = false ∧ halbjahresSitzungenErfuellt false true = false := by decide
example : ausserordentlicheEinzuberufen 10 30 false true true = true ∧ ausserordentlicheEinzuberufen 9 30 false true true = false ∧
    ausserordentlicheEinzuberufen 1 30 true true true = true ∧ ausserordentlicheEinzuberufen 10 30 false false true = false ∧
    ausserordentlicheEinzuberufen 10 30 false true false = false ∧ ausserordentlicheEinzuberufen 31 30 false true true = false ∧
    ausserordentlicheEinzuberufen 0 0 false true true = false := by decide
example : praesidentDarfEinberufen true = .ja ∧ praesidentDarfEinberufen false = .offen := by decide
example : ausserordentlicheRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .ja ∧ ausserordentlicheRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = .nein ∧
    ausserordentlicheRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel
example : einberuferLeitet false = .ja ∧ einberuferLeitet true = .nein := by decide
def kurieK (j : Nat) : Kurienstimme := ⟨20, 12, j⟩
example : viertelDerKurie (kurieK 5) = .ja ∧ viertelDerKurie (kurieK 4) = .offen ∧ viertelDerKurie (kurieK 2) = .nein ∧ viertelDerKurie ⟨20, 0, 5⟩ = .offen := by decide
example : gewaehltAlsPraesident 40 21 (kurieK 5) (kurieK 5) = .ja ∧ gewaehltAlsPraesident 40 20 (kurieK 5) (kurieK 5) = .nein ∧
    gewaehltAlsPraesident 40 41 (kurieK 5) (kurieK 5) = .nein ∧ gewaehltAlsPraesident 40 30 (kurieK 2) (kurieK 5) = .nein ∧
    gewaehltAlsPraesident 40 30 (kurieK 5) (kurieK 4) = .offen := by decide
example : gewaehltAlsVize true .angestellte .niedergelassene 40 30 (kurieK 5) (kurieK 5) = .ja ∧
    gewaehltAlsVize true .angestellte .angestellte 40 30 (kurieK 5) (kurieK 5) = .nein ∧
    gewaehltAlsVize false .angestellte .niedergelassene 40 30 (kurieK 5) (kurieK 5) = .nein := by decide
example : einladungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ true = true ∧ einladungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 14⟩ true = false ∧
    einladungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ false = false := by decide +kernel
example : tagesordnungBestimmt true = .ja ∧ tagesordnungBestimmt false = .offen ∧ ohneBekanntmachungZulaessig true true false = .ja ∧
    ohneBekanntmachungZulaessig true true true = .nein ∧ ohneBekanntmachungZulaessig true false false = .offen ∧
    ohneBekanntmachungZulaessig false true false = .offen := by decide
def sitzung (ja nein : Nat) : Abstimmung := ⟨20, 10, ja, nein, false, true⟩
example : angenommen (sitzung 6 4) = true ∧ angenommen (sitzung 5 5) = true ∧ angenommen { sitzung 5 5 with vorsitzJa := false } = false ∧
    angenommen { sitzung 5 5 with geheim := true } = false ∧ angenommen (sitzung 4 6) = false ∧ angenommen { sitzung 6 4 with anwesende := 9 } = false ∧
    angenommen { sitzung 6 4 with anwesende := 21 } = false ∧ angenommen (sitzung 0 0) = false ∧ beschlussfaehig (sitzung 6 4) = true := by decide
example : aufloesungBeschlossen (sitzung 6 3) 5 = true ∧ aufloesungBeschlossen (sitzung 6 4) 5 = false ∧ aufloesungBeschlossen (sitzung 6 3) 4 = false ∧
    aufloesungBeschlossen { sitzung 6 3 with anwesende := 9 } 5 = false ∧ aufloesungBeschlossen (sitzung 0 0) 5 = false := by decide
example : satzungswfBeschlossen { sitzung 8 4 with anwesende := 14 } = true ∧ satzungswfBeschlossen { sitzung 8 4 with anwesende := 13 } = false ∧
    satzungswfBeschlossen { sitzung 8 5 with anwesende := 14 } = false ∧ satzungswfBeschlossen { sitzung 0 0 with anwesende := 14 } = false := by decide

-- Grenzfälle: Gleichstände, Stichtage selbst, genau erreichte Quoten.
example : dhondtMitLos [600, 600] 1 = none ∧ dhondtMitLos [1, 1] 1 = none ∧ dhondtMitLos [0, 600, 600] 1 = none := by decide
example : mandatsverteilung [300, 900] 12 = some [3, 9] ∧ mandatsverteilung [200, 1000] 12 = none := by decide
example : einspruchRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ anfechtungZulaessig true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    eroeffnungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧ ausserordentlicheRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel
example : huerdeErreicht 1 1 = true ∧ huerdeErreicht 0 0 = false ∧ huerdeErreicht 100 2501 = false ∧
    ausserordentlicheEinzuberufen 1 1 false true true = true ∧ briefstimmeZaehlt gutesKuvert = true := by decide
example : viertelDerKurie ⟨4, 1, 1⟩ = .ja ∧ viertelDerKurie ⟨20, 21, 5⟩ = .offen ∧ viertelDerKurie ⟨20, 20, 5⟩ = .ja ∧
    gewaehltAlsPraesident 40 40 (kurieK 5) (kurieK 5) = .ja := by decide
example : beschlussfaehig ⟨20, 20, 6, 4, false, true⟩ = true ∧ angenommen (sitzung 1 1) = true ∧
    aufloesungBeschlossen (sitzung 1 0) 5 = true ∧ satzungswfBeschlossen { sitzung 1 0 with anwesende := 14 } = true ∧
    satzungswfBeschlossen ⟨21, 14, 8, 4, false, true⟩ = true ∧ satzungswfBeschlossen ⟨20, 20, 8, 4, false, true⟩ = true := by decide

end AustrianLawLean.AerzteG.Kammerwahl
