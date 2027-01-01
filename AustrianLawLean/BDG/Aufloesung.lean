import AustrianLawLean.BDG.Ernennung
import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.StGB.Amtsverlust

/-!
# Bundesbeamte: Auflösung des Dienstverhältnisses, Austritt, Wartefrist und Ausbildungskosten (§§ 20, 21 BDG 1979)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979),
Gesetzesnummer `10008470`: § 20 (`NOR40265544`), § 21 (`NOR40030909`). Eine kundgemachte künftige Fassung gibt es nicht.
Personenkreis: Beamtinnen und Beamte des Bundes (§ 1 BDG). Nach § 155 Abs 9 sind § 20 Abs 4 bis 7 auf
Universitätslehrerinnen und Universitätslehrer nicht anzuwenden. Vertragsbedienstete, Landes- und Gemeindebeamte und
Richter fallen nicht darunter.

Zitate:
* **§ 20 Abs 1 BDG (Einleitung, Z 1 bis 3):** „Das Dienstverhältnis wird aufgelöst durch 1. Austritt, 2. Kündigung des
  provisorischen Dienstverhältnisses, 3. Entlassung, […]“. Weiter nennt der Absatz: 3a. rechtskräftige Verurteilung
  wegen bestimmter Vorsatzdelikte, 4. Amtsverlust, 4a. Eintritt der Unzulässigkeit der Zurückziehung eines Antrages auf
  einen besonderen Erstattungsbetrag, 5. Verlust der Staatsbürgerschaft oder Wegfall des Arbeitsmarktzugangs, 6.
  Begründung eines Dienstverhältnisses zu einem Land als Mitglied eines Landesverwaltungsgerichts, 7. Tod.
* **§ 20 Abs 2 BDG:** „Beim Beamten des Ruhestandes wird das Dienstverhältnis außerdem aufgelöst durch 1. Verhängung
  der Disziplinarstrafe des Verlustes aller aus dem Dienstverhältnis fließenden Rechte und Ansprüche, 2. Verurteilung
  durch ein inländisches Gericht wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen zu einer
  Freiheitsstrafe, wenn a) die verhängte Freiheitsstrafe ein Jahr übersteigt oder b) die nicht bedingt nachgesehene
  Freiheitsstrafe sechs Monate übersteigt. Das Dienstverhältnis wird jedoch nicht aufgelöst, wenn diese Rechtsfolge
  bedingt nachgesehen wird, es sei denn, dass die Nachsicht widerrufen wird.“
* **§ 20 Abs 3a BDG:** „Der Beamtin oder dem Beamten ist es für die Dauer von sechs Monaten nach Auflösung des
  Dienstverhältnisses untersagt, für einen Rechtsträger, 1. der nicht der Kontrolle des Rechnungshofes, eines
  Landesrechnungshofes oder einer vergleichbaren internationalen oder ausländischen Kontrolleinrichtung unterliegt, und
  2. auf dessen Rechtsposition ihre oder seine dienstlichen Entscheidungen im Zeitraum von zwölf Monaten vor der
  Auflösung des Dienstverhältnisses maßgeblichen Einfluss hatten, tätig zu werden, wenn die Ausübung dieser Tätigkeit
  geeignet ist, das Vertrauen der Allgemeinheit in die sachliche Wahrnehmung ihrer oder seiner vormals dienstlichen
  Aufgaben zu beeinträchtigen. Für den Fall des Zuwiderhandelns hat die Beamtin oder der Beamte dem Bund eine
  Konventionalstrafe in Höhe des Dreifachen des für den letzten Monat des Dienstverhältnisses gebührenden Monatsbezuges
  zu leisten. Der Anspruch auf Erfüllung oder auf Ersatz eines weiteren Schadens ist ausgeschlossen.“
* **§ 20 Abs 3b BDG:** „Abs. 3a ist nicht anzuwenden, wenn 1. dadurch das Fortkommen der Beamtin oder des Beamten
  unbillig erschwert wird, 2. der für den letzten Monat des Dienstverhältnisses gebührende Monatsbezug das Zwanzigfache
  der täglichen Höchstbeitragsgrundlage nach § 45 des Allgemeinen Sozialversicherungsgesetzes (ASVG), BGBl. Nr.
  189/1955, nicht übersteigt, 3. der Dienstgeber oder eine oder einer seiner Vertreterinnen oder Vertreter durch
  schuldhaftes Verhalten der Beamtin oder dem Beamten begründeten Anlass zum Austritt gegeben hat oder 4. der
  Dienstgeber das provisorische Dienstverhältnis kündigt, sofern keiner der in § 10 Abs. 4 Z 1, 3 oder 4 aufgezählten
  Gründe vorliegt.“
* **§ 20 Abs 4 BDG:** „Eine Beamtin oder ein Beamter hat dem Bund im Fall der Auflösung des Dienstverhältnisses nach
  Abs. 1 Z 1 bis 5 die Ausbildungskosten zu ersetzen. Der Ersatz der Ausbildungskosten reduziert sich pro vollendetem
  Monat des Dienstverhältnisses nach der Beendigung der Ausbildung um ein Achtundvierzigstel, bei Pilotinnen und
  Piloten um ein Sechsundneunzigstel. Der Ersatz der Ausbildungskosten entfällt, wenn 1. das Dienstverhältnis aus den im
  § 10 Abs. 4 Z 2 und 5 angeführten Gründen gekündigt worden ist oder 2. die Ausbildungskosten für die betreffende
  Verwendung das Sechsfache des Referenzbetrages gemäß § 3 Abs. 4 GehG nicht übersteigen.“
* **§ 20 Abs 5 Satz 2 BDG:** „Der Anspruch auf Ersatz der Ausbildungskosten verjährt nach drei Jahren ab der Auflösung
  des Dienstverhältnisses.“
* **§ 21 Abs 1 bis 3 BDG:** „Der Beamte kann schriftlich seinen Austritt aus dem Dienstverhältnis erklären. (2) Die
  Austrittserklärung wird mit Ablauf des Monates wirksam, den der Beamte bestimmt, frühestens jedoch mit Ablauf des
  Monates, in dem sie abgegeben wurde. Hat der Beamte keinen oder einen früheren Zeitpunkt der Wirksamkeit bestimmt, so
  wird die Austrittserklärung ebenfalls mit Ablauf des Monates wirksam, in dem sie abgegeben wurde. (3) Der Beamte kann
  die Erklärung nach Abs. 1 bis spätestens einen Monat vor ihrem Wirksamwerden widerrufen. Ein späterer Widerruf wird
  nur wirksam, wenn die Dienstbehörde ausdrücklich zugestimmt hat.“

* **§ 20 Abs 1 Z 3a bis 5 BDG:** „rechtskräftige Verurteilung durch ein inländisches Gericht ausschließlich oder auch
  wegen eines ab dem 1. Jänner 2013 begangenen Vorsatzdelikts gemäß den §§ 92, 201 bis 217, 312 und 312a StGB,“
  und Z 5 lit b „Wegfall der Erfüllung der Ernennungserfordernisse gemäß § 4 Abs. 1 Z 1 lit. b bei sonstigen
  Verwendungen,“
* **§ 20 Abs 6 und 7 BDG:** „Wird ein Vertragsbediensteter zum Beamten ernannt, so gelten die Abs. 4 und 5 mit der
  Maßgabe, daß die Zeiten als Vertragsbediensteter wie im Beamtendienstverhältnis zugebrachte Zeiten zu behandeln
  sind.“ „Bei der Reduktion des Ersatzes der Ausbildungskosten nach Abs. 4 zweiter Satz sind Zeiten eines
  Karenzurlaubes, mit Ausnahme einer Karenz nach dem Mutterschutzgesetz (MSchG), BGBl. Nr 221/1979, oder
  Väter-Karenzgesetz (VKG), BGBl. Nr. 299/1990, nicht zu berücksichtigen.“
* **§ 21 Abs 4 Schlussteil BDG:** „die zu einem Zeitpunkt abgegeben wird, in dem Anspruch auf eine Einsatzzulage nach
  dem Einsatzzulagengesetz, BGBl. Nr. 423/1992, besteht, erst mit Ablauf jenes Monats wirksam, der der Beendigung der
  Verwendung im jeweiligen Einsatz folgt.“ (für Militärpersonen, Berufsoffiziere und Beamte in einer
  Unteroffiziersfunktion nach § 61 Abs 15 Wehrgesetz 2001)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §20" --gericht Vwgh --text` (73 Treffer, die ersten zehn gelesen).
* **VwGH Ro 2019/12/0008 (ECLI:AT:VWGH:2021:RO2019120008.J03):** Der Gerichtshof bezeichnet den „maßgeblichen“ Einfluss des § 20 BDG als Voraussetzung der Konventionalstrafe der Wartefrist (im Rechtssatz »Schadenersatzpflicht«; Vergleich mit dem NÖ LBedG 2006, das nur „Einfluss“ verlangt) und gibt die Materialien wieder (AB 1610 BlgNR 24. GP): »[b]loße
  Beratungs- und Informationstätigkeiten im Rahmen der dienstlichen Aufgaben - wie sie etwa auch in § 43 Abs. 3 BDG 1979 als
  allgemeine Dienstpflicht normiert sind - … keinen maßgeblichen Einfluss«. Ob Einfluss „maßgeblich“ war, ist Wertung
  (Parameter `massgeblicherEinfluss`).
* **VwGH Ra 2015/12/0031 (ECLI:AT:VWGH:2018:RA2015120031.L01):** »Die Kosten einer Ausbildung sind unabhängig davon zu
  ersetzen, ob der Beamte verpflichtet war, diese Ausbildung zu durchlaufen oder er dazu hätte verpflichtet werden
  können (vgl. VwGH 30.3.2011, 2007/12/0066= VwSlg 18097 A/2011, zu § 20 Abs. 4 BDG 1979).« Das Modell fragt deshalb nicht
  nach dem Zwang zur Ausbildung.
* Die Frage, ob die Wartefrist (Abs 3a) mit dem Tag nach der Auflösung beginnt, wurde in dieser Abfrage nicht gefunden.

## Befunde

* **Ausbildungskosten schmelzen ab (`ersatz_mono`, `ersatz_null_nach_48_monaten`):** Das Modell rechnet eine gerade Abschreibung:
  Mit jedem vollendeten Monat nach der Ausbildung sinkt der Ersatz um ein Achtundvierzigstel der Kosten (abgerundet); nach 48 Monaten ist er null, bei Piloten nach 96
  (`ersatz_pilot_nach_48_monaten`). Er ist nie höher als die Kosten (`ersatz_le_kosten`).
* **Kein Ersatz bei Tod oder Landesverwaltungsgericht (`kein_ersatz_bei_tod`):** Die Ersatzpflicht trifft nur die Auflösungsgründe Z 1
  bis 5 des Abs 1 (Z 1, 2, 3, 3a, 4, 4a, 5), nicht Z 6 und Z 7.
* **Kündigung wegen Gesundheit oder Bedarfsmangel (`ersatz_entfaellt_bei_gesundheit`):** Dann entfällt der Ersatz ganz, bei
  jeder anderen Kündigung des provisorischen Dienstverhältnisses nicht.
* **Wartefrist und Konventionalstrafe (`strafe_ist_dreifacher_monatsbezug`, `kleiner_bezug_ausgenommen`):** Die Strafe beträgt immer das
  Dreifache des letzten Monatsbezugs; wer nicht mehr als das Zwanzigfache der täglichen Höchstbeitragsgrundlage bezog, ist
  ausgenommen. Mit der Höchstbeitragsgrundlage von 231 Euro für 2026 (`ASVG.Beitragsgrundlage.hbgTag2026`) liegt die Schwelle bei
  4 620 Euro.
* **Austritt (`austritt_nie_frueher_als_abgabemonat`):** Die Austrittserklärung wirkt mit Ablauf des Monats der Abgabe oder eines
  späteren Monats, nie früher.
* **Beamte des Ruhestandes (`ruhestand_aufloesung_nur_ohne_nachsicht`):** Eine Freiheitsstrafe über ein Jahr oder eine unbedingte über sechs
  Monate löst das Dienstverhältnis auf, außer die Rechtsfolge wurde bedingt nachgesehen und die Nachsicht nicht widerrufen.

**Annahmen:** Der Ersatz wird in Cent auf den ganzen Cent abgerundet (der Wortlaut nennt keine Rundung). Die Wartefrist
umfasst die Tage nach der Auflösung bis zu dem Tag, der sechs Monate später dieselbe Zahl trägt (Anlehnung an § 32 Abs 2 AVG,
nicht geprüft). Die Höchstbeitragsgrundlage und der Referenzbetrag des GehG sind Parameter; die Beispiele nehmen den ASVG-Wert
2026 und für den Referenzbetrag einen erfundenen Wert.

**Mutation:** `aufloesungDurchAmtsverlust` reicht an `StGB.Amtsverlust` weiter und hat keinen gültigen Mutanten.

## Nicht modelliert

* Die Entlassung (§ 20 Abs 1 Z 3) und die Kündigung (§ 10) als Tatbestände: Hier nur als Auflösungsgrund. Der
  besondere Erstattungsbetrag (Z 4a) und der Wechsel an ein Landesverwaltungsgericht (Z 6) sind Eingaben.
* Die sinngemäße Anwendung des GehG (§§ 13a Abs 2, 13b Abs 4) auf den Ersatzanspruch.
* Ob die Tätigkeit „geeignet ist, das Vertrauen der Allgemeinheit in die sachliche Wahrnehmung ihrer oder seiner vormals dienstlichen Aufgaben zu beeinträchtigen“ und ob das Fortkommen „unbillig
  erschwert“ wird (Wertungen, Parameter).

@nicht-modelliert p20/abs3/satz1: alle Anwartschaften, Rechte und Befugnisse erlöschen, soweit nichts anderes bestimmt ist; welche Gesetze anderes bestimmen, prüft das Modell nicht
@nicht-modelliert p20/abs3/satz2: Ansprüche für die Zeit vor der Auflösung bleiben bestehen; welche das sind, steht im Besoldungsrecht
@nicht-modelliert p20/abs3c: Pflicht zur schriftlichen Unterrichtung über das Verbot; ob ihr Unterbleiben das Verbot berührt, sagt der Text nicht, das Modell prüft das Verbot unabhängig davon
@nicht-modelliert p20/abs4b: Feststellung der Kosten mit Bescheid am Ende der Ausbildung ist Verfahren; das Modell nimmt die Kosten als Eingabe
@nicht-modelliert p20/abs5/satz1: Zuständigkeit für die Feststellung beim Ausscheiden ist Verfahren ohne Wirkung auf die Höhe
@nicht-modelliert p20/abs5/satz3: sinngemäße Anwendung von GehG-Bestimmungen (Übergenuss, Verjährung) ist nicht modelliert; Rückzahlungsfragen daraus bleiben offen
@nicht-modelliert p20/abs2/z1: die Disziplinarstrafe selbst steht in `BDG.Disziplinar`; die Auflösung folgt unmittelbar aus ihrer Verhängung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 21 BDG (Auflösung, Ausbildungskostenersatz, Wartefrist, Austritt), VwGH Ra 2015/12/0031, Ro 2019/12/0008 | `kein_ersatz_bei_tod`, `restbetrag_le`, `restbetrag_mono`, `restbetrag_null`, `ersatz_le_kosten`, `ersatz_mono`, `ersatz_null_nach_48_monaten`, `ersatz_pilot_nach_48_monaten`, `ersatz_entfaellt_bei_gesundheit`, `strafe_ist_dreifacher_monatsbezug`, `kleiner_bezug_ausgenommen`, `austritt_nie_frueher_als_abgabemonat`, `ruhestand_aufloesung_nur_ohne_nachsicht`, `bdg_z3a_grenzen`, `bdg_amtsverlust_loest_auf`, `bdg_z5_grenzen`, `bdg_ausbildungskosten_beispiel`, `bdg_reduktionsmonate_beispiel`, `bdg_einsatz_beispiele`, `bdg_austritt_widerruf_beispiele`, `bdg_aufloesung_grenzen`

namespace AustrianLawLean.BDG.Aufloesung

open Grundlagen
open Grundlagen.Datum
open BDG.Ernennung

/-! ## Die Auflösungsgründe (§ 20 Abs 1 BDG) -/

/-- Das Delikt für § 20 Abs 1 Z 3a: ein Paragraf des StGB, mit § 312a eigens. -/
inductive StgbDelikt where
  /-- Nummer des Paragrafen; Paragrafen mit Buchstaben zwischen §§ 201 und 217 (etwa § 207a) mit ihrer Nummer. Andere
      Paragrafen mit Buchstaben (etwa § 312b) sind nicht erfasst und dürfen nicht als § 312 eingegeben werden. -/
  | paragraf (n : Nat)
  /-- § 312a StGB. -/
  | p312a
  deriving DecidableEq, Repr

/-- Gehört das Delikt zu §§ 92, 201 bis 217, 312 oder 312a StGB? -/
def StgbDelikt.erfasst : StgbDelikt → Bool
  | .paragraf n => n == 92 || (201 ≤ n && n ≤ 217) || n == 312
  | .p312a => true

/-- Die Gründe, aus denen das Dienstverhältnis eines Beamten des Dienststandes aufgelöst wird (§ 20 Abs 1).

    @key p20/abs1/satz1, p20/abs1/z1, p20/abs1/z2, p20/abs1/z3, p20/abs1/z4a, p20/abs1/z6, p20/abs1/z7 -/
inductive Aufloesungsgrund where
  /-- Z 1: Austritt (§ 21). -/
  | austritt
  /-- Z 2: Kündigung des provisorischen Dienstverhältnisses (§ 10). -/
  | kuendigungProvisorisch
  /-- Z 3: Entlassung. -/
  | entlassung
  /-- Z 3a: rechtskräftige Verurteilung wegen bestimmter Vorsatzdelikte. -/
  | verurteilung
  /-- Z 4: Amtsverlust nach § 27 Abs 1 StGB. -/
  | amtsverlust
  /-- Z 4a: Unzulässigkeit der Zurückziehung eines Antrags auf Erstattungsbetrag. -/
  | erstattungsbetrag
  /-- Z 5: Verlust der Staatsbürgerschaft oder Wegfall des Arbeitsmarktzugangs. -/
  | verlustStaatsbuergerschaft
  /-- Z 6: Dienstverhältnis zu einem Land als Mitglied eines Landesverwaltungsgerichts. -/
  | landesverwaltungsgericht
  /-- Z 7: Tod. -/
  | tod
  deriving DecidableEq, Repr

/-- § 20 Abs 1 Z 3a: Löst eine Verurteilung wegen eines Vorsatzdelikts nach §§ 92, 201 bis 217, 312 oder 312a StGB das
    Dienstverhältnis auf? `delikt` ist der Paragraf des StGB, `tatzeit` der Tattag. Alle
    Bedingungen: rechtskräftig, inländisches Gericht, Vorsatz, Tatzeit ab 1. Jänner 2013.

    @key p20/abs1/z3a -/
def aufloesungNachZ3a (delikt : StgbDelikt) (tatzeit : Datum) (rechtskraeftig inlaendisch vorsaetzlich : Bool) : Bool :=
  delikt.erfasst && le ⟨2013, 1, 1⟩ tatzeit && rechtskraeftig && inlaendisch && vorsaetzlich

/-- Beispiele: §§ 92, 201, 217, 312, 312a erfasst; § 91, § 218 nicht; Tat am 31. 12. 2012 nicht, am 1. 1. 2013 ja; ohne
    Rechtskraft, bei ausländischem Gericht oder fahrlässig nicht. -/
theorem bdg_z3a_grenzen :
    aufloesungNachZ3a (.paragraf 92) ⟨2013, 1, 1⟩ true true true = true ∧
    aufloesungNachZ3a (.paragraf 201) ⟨2020, 5, 5⟩ true true true = true ∧
    aufloesungNachZ3a (.paragraf 217) ⟨2020, 5, 5⟩ true true true = true ∧
    aufloesungNachZ3a (.paragraf 218) ⟨2020, 5, 5⟩ true true true = false ∧
    aufloesungNachZ3a (.paragraf 91) ⟨2020, 5, 5⟩ true true true = false ∧
    aufloesungNachZ3a (.paragraf 312) ⟨2020, 5, 5⟩ true true true = true ∧
    aufloesungNachZ3a .p312a ⟨2020, 5, 5⟩ true true true = true ∧
    aufloesungNachZ3a (.paragraf 92) ⟨2012, 12, 31⟩ true true true = false ∧
    aufloesungNachZ3a (.paragraf 92) ⟨2020, 5, 5⟩ false true true = false ∧
    aufloesungNachZ3a (.paragraf 92) ⟨2020, 5, 5⟩ true false true = false ∧
    aufloesungNachZ3a (.paragraf 92) ⟨2020, 5, 5⟩ true true false = false := by
  decide

/-- § 20 Abs 1 Z 4: Amtsverlust nach § 27 Abs 1 StGB; der Tatbestand steht in `StGB.Amtsverlust`. Eine bedingte
    Nachsicht (§ 44 Abs 2 StGB) hindert ihn.

    @key p20/abs1/z4 -/
def aufloesungDurchAmtsverlust (v : StGB.Amtsverlust.Verurteilung) (bedingtNachgesehen : Grundlagen.Wertung.Wertung) :
    Grundlagen.Wertung.Wertung :=
  StGB.Amtsverlust.amtsverlustTritt v bedingtNachgesehen

/-- Beispiel: 13 Monate lösen auf, außer bei bedingter Nachsicht; 12 Monate ohne unbedingten Teil nicht. -/
theorem bdg_amtsverlust_loest_auf :
    aufloesungDurchAmtsverlust (StGB.Amtsverlust.muster 13 0) .nein = .ja ∧
    aufloesungDurchAmtsverlust (StGB.Amtsverlust.muster 13 0) .ja = .nein ∧
    aufloesungDurchAmtsverlust (StGB.Amtsverlust.muster 12 0) .nein = .nein := by
  decide

/-- § 20 Abs 1 Z 5: Löst der Verlust der Staatsbürgerschaft oder des Arbeitsmarktzugangs auf? Bei Verwendungen nach
    § 42a der Verlust der österreichischen Staatsbürgerschaft, sonst der Wegfall der Erfüllung des § 4 Abs 1 Z 1 lit b
    (österreichische Staatsbürgerschaft oder unbeschränkter Zugang zum Arbeitsmarkt). Die Eingaben beschreiben den
    Stand nach dem Ereignis.

    @key p20/abs1/z5/lita, p20/abs1/z5/litb -/
def aufloesungNachZ5 (verwendung42a oesterreicher arbeitsmarktzugang : Bool) : Bool :=
  if verwendung42a then !oesterreicher else !oesterreicher && !arbeitsmarktzugang

/-- Beispiele: Bei § 42a löst der Verlust der Staatsbürgerschaft trotz Arbeitsmarktzugangs auf, sonst nicht. -/
theorem bdg_z5_grenzen :
    aufloesungNachZ5 true false true = true ∧ aufloesungNachZ5 false false true = false ∧
    aufloesungNachZ5 false false false = true ∧ aufloesungNachZ5 true true false = false ∧
    aufloesungNachZ5 false true false = false := by
  decide

/-- § 20 Abs 4 Satz 1: Ersatz der Ausbildungskosten bei Auflösung nach Abs 1 Z 1 bis 5 (das sind hier alle
    Gründe außer Landesverwaltungsgericht und Tod). -/
def ausbildungskostenPflicht : Aufloesungsgrund → Bool
  | .landesverwaltungsgericht | .tod => false
  | _ => true

/-- Befund: Bei Tod und beim Wechsel an ein Landesverwaltungsgericht entsteht keine Pflicht zum Ersatz der
    Ausbildungskosten, bei allen anderen Auflösungsgründen schon. -/
theorem kein_ersatz_bei_tod :
    ausbildungskostenPflicht .tod = false ∧ ausbildungskostenPflicht .landesverwaltungsgericht = false ∧
    ausbildungskostenPflicht .austritt = true ∧ ausbildungskostenPflicht .kuendigungProvisorisch = true ∧
    ausbildungskostenPflicht .entlassung = true ∧ ausbildungskostenPflicht .verurteilung = true ∧
    ausbildungskostenPflicht .amtsverlust = true ∧ ausbildungskostenPflicht .erstattungsbetrag = true ∧
    ausbildungskostenPflicht .verlustStaatsbuergerschaft = true := by
  decide

/-- § 20 Abs 4 Satz 3 Z 1: Der Ersatz entfällt, wenn gekündigt wurde aus den Gründen des § 10 Abs 4 Z 2
    (Gesundheit) oder Z 5 (Bedarfsmangel). -/
def entfaelltWegenKuendigungsgrund : Option Kuendigungsgrund → Bool
  | some .gesundheit | some .bedarfsmangel => true
  | _ => false

/-- Der Teil der Kosten, der nach `m` vollendeten Monaten noch zu ersetzen ist: `kosten * (n - m) / n`
    mit `n = 48` (Piloten 96), nach `n` Monaten null. Abgerundet auf ganze Cent. -/
def restbetrag (kosten n m : Nat) : Nat := kosten * (n - min m n) / n

/-- § 20 Abs 4a: Die nach Abs 4 zu berücksichtigenden Ausbildungskosten in Cent: die Kosten ohne Grundausbildung,
    ohne Vertretungskosten und ohne die während der Ausbildung zugeflossenen Bezüge; durch die Ausbildung verursachte
    Reisegebühren zählen mit.

    @key p20/abs4a/satz1, p20/abs4a/z1, p20/abs4a/z2, p20/abs4a/z3, p20/abs4a/s1 -/
def ausbildungskosten (gesamt grundausbildung vertretung bezuegeOhneReisegebuehren : Nat) : Nat :=
  gesamt - grundausbildung - vertretung - bezuegeOhneReisegebuehren

/-- Beispiel: Von 100 Cent Gesamtkosten gehen 20 Grundausbildung, 10 Vertretung und 30 Bezüge ab, es bleiben 40 (darin
    die Reisegebühren). -/
theorem bdg_ausbildungskosten_beispiel : ausbildungskosten 100 20 10 30 = 40 ∧ ausbildungskosten 25 20 10 0 = 0 := by
  decide

/-- § 20 Abs 6 und 7: Die vollendeten Monate für die Abschmelzung: die Monate als Beamtin oder Beamter und als
    Vertragsbedienstete nach dem Ende der Ausbildung (wenn die Person zum Beamten ernannt wurde), ohne Karenzurlaube,
    ausgenommen Karenzen nach MSchG und VKG (diese zählen mit).

    @key p20/abs6, p20/abs7 -/
def reduktionsmonate (beamtenmonate vertragsmonate sonstigeKarenzmonate : Nat) : Nat :=
  beamtenmonate + vertragsmonate - sonstigeKarenzmonate

/-- Beispiel: 10 Monate als Beamtin, 8 als Vertragsbedienstete, 5 sonstige Karenz: 13 Monate. -/
theorem bdg_reduktionsmonate_beispiel : reduktionsmonate 10 8 5 = 13 ∧ reduktionsmonate 0 0 3 = 0 := by decide

/-- § 20 Abs 4 BDG: Ersatz der Ausbildungskosten in Cent. `kosten` sind die nach Abs 4a ermittelten
    Ausbildungskosten, `referenzbetrag` der Referenzbetrag nach § 3 Abs 4 GehG, `vollendeteMonate` die Monate des
    Dienstverhältnisses nach der Beendigung der Ausbildung (`reduktionsmonate`), `kuendigung` der Kündigungsgrund bei
    einer Kündigung. Bei Universitätslehrerinnen und -lehrern gilt Abs 4 nicht (§ 155 Abs 9).

    @key p20/abs4/satz1, p20/abs4/satz2, p20/abs4/satz3, p20/abs4/z1, p20/abs4/z2 -/
def ausbildungskostenErsatz (g : Aufloesungsgrund) (kuendigung : Option Kuendigungsgrund)
    (kosten referenzbetrag vollendeteMonate : Nat) (pilot universitaetslehrer : Bool) : Nat :=
  if universitaetslehrer || !ausbildungskostenPflicht g then 0
  else if g == .kuendigungProvisorisch && entfaelltWegenKuendigungsgrund kuendigung then 0
  else if kosten ≤ 6 * referenzbetrag then 0
  else restbetrag kosten (if pilot then 96 else 48) vollendeteMonate

/-- Der Rest ist nie größer als die Kosten. -/
theorem restbetrag_le (kosten n m : Nat) (_hn : 0 < n) : restbetrag kosten n m ≤ kosten := by
  unfold restbetrag
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm n kosten]
  exact Nat.mul_le_mul_left _ (by omega)

/-- Mehr vollendete Monate verringern den Rest nie. -/
theorem restbetrag_mono (kosten n m1 m2 : Nat) (h : m1 ≤ m2) : restbetrag kosten n m2 ≤ restbetrag kosten n m1 := by
  unfold restbetrag
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  omega

/-- Nach `n` vollendeten Monaten ist nichts mehr zu ersetzen. -/
theorem restbetrag_null (kosten n m : Nat) (h : n ≤ m) : restbetrag kosten n m = 0 := by
  unfold restbetrag
  have : n - min m n = 0 := by omega
  simp [this]

/-- Befund: Der Ersatz ist nie höher als die Kosten. -/
theorem ersatz_le_kosten (g : Aufloesungsgrund) (k : Option Kuendigungsgrund) (kosten ref m : Nat) (p u : Bool) :
    ausbildungskostenErsatz g k kosten ref m p u ≤ kosten := by
  unfold ausbildungskostenErsatz
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.zero_le _
    · split
      · exact Nat.zero_le _
      · exact restbetrag_le _ _ _ (by split <;> decide)

/-- Befund: Je länger das Dienstverhältnis nach der Ausbildung dauert, desto weniger ist zu ersetzen: Der Ersatz
    steigt nie, wenn die vollendeten Monate steigen (gerade Abschreibung, abgerundet). -/
theorem ersatz_mono (g : Aufloesungsgrund) (k : Option Kuendigungsgrund) (kosten ref m1 m2 : Nat) (p u : Bool)
    (h : m1 ≤ m2) :
    ausbildungskostenErsatz g k kosten ref m2 p u ≤ ausbildungskostenErsatz g k kosten ref m1 p u := by
  unfold ausbildungskostenErsatz
  split
  · exact Nat.le_refl _
  · split
    · exact Nat.le_refl _
    · split
      · exact Nat.le_refl _
      · exact restbetrag_mono _ _ _ _ h

/-- Befund: Nach 48 vollendeten Monaten ist nichts mehr zu ersetzen (bei Piloten erst nach 96, siehe
    `ersatz_pilot_nach_48_monaten`). -/
theorem ersatz_null_nach_48_monaten (g : Aufloesungsgrund) (k : Option Kuendigungsgrund) (kosten ref m : Nat)
    (h : 48 ≤ m) : ausbildungskostenErsatz g k kosten ref m false false = 0 := by
  unfold ausbildungskostenErsatz
  split
  · rfl
  · split
    · rfl
    · split
      · rfl
      · exact restbetrag_null _ _ _ (by simpa using h)

/-- Befund: Bei Piloten ist nach 48 Monaten noch die Hälfte zu ersetzen (Beispiel mit 48 000 Euro Kosten,
    Referenzbetrag 1 000 Euro: 24 000 Euro bleiben). -/
theorem ersatz_pilot_nach_48_monaten :
    ausbildungskostenErsatz .austritt none 4800000 100000 48 true false = 2400000 ∧
    ausbildungskostenErsatz .austritt none 4800000 100000 48 false false = 0 := by
  decide

/-- Befund: Bei einer Kündigung aus gesundheitlichen Gründen entfällt der Ersatz ganz, bei einer Kündigung wegen
    pflichtwidrigen Verhaltens nicht. -/
theorem ersatz_entfaellt_bei_gesundheit :
    ausbildungskostenErsatz .kuendigungProvisorisch (some .gesundheit) 4800000 100000 6 false false = 0 ∧
    ausbildungskostenErsatz .kuendigungProvisorisch (some .bedarfsmangel) 4800000 100000 6 false false = 0 ∧
    ausbildungskostenErsatz .kuendigungProvisorisch (some .pflichtwidrigkeit) 4800000 100000 6 false false = 4200000 := by
  decide

/-- Beispiele (Kosten und Referenzbetrag erfunden: Kosten 12 000 Euro, Referenzbetrag 1 500 Euro, sodass 6 mal
    Referenzbetrag 9 000 Euro sind): Nach 12 vollendeten Monaten sind drei Viertel zu ersetzen (9 000 Euro). Bei
    Kosten von 9 000 Euro (nicht über der Grenze) und bei Tod nichts. -/
example :
    ausbildungskostenErsatz .austritt none 1200000 150000 12 false false = 900000 ∧
    ausbildungskostenErsatz .austritt none 900000 150000 0 false false = 0 ∧
    ausbildungskostenErsatz .tod none 1200000 150000 0 false false = 0 ∧
    ausbildungskostenErsatz .austritt none 1200000 150000 48 false false = 0 ∧
    ausbildungskostenErsatz .austritt none 1200000 150000 12 false true = 0 := by
  decide

/-- § 20 Abs 5 Satz 2: Der Anspruch auf Ersatz verjährt mit Ablauf des Tages, der drei Jahre nach der Auflösung
    dieselbe Zahl trägt (Anlehnung an § 32 Abs 2 AVG).

    @key p20/abs5/satz2 -/
def ersatzAnspruchVerjaehrtAm (aufloesung : Datum) : Datum := plusJahre aufloesung 3

example : ersatzAnspruchVerjaehrtAm ⟨2027, 3, 31⟩ = ⟨2030, 3, 31⟩ := by decide

/-! ## Wartefrist und Konventionalstrafe (§ 20 Abs 3a bis 3c BDG) -/

/-- Die Ausnahmen des § 20 Abs 3b BDG. -/
inductive Ausnahme where
  /-- Z 1: das Fortkommen wird unbillig erschwert. -/
  | fortkommenErschwert
  /-- Z 2: Monatsbezug höchstens das Zwanzigfache der täglichen Höchstbeitragsgrundlage. -/
  | geringerMonatsbezug
  /-- Z 3: der Dienstgeber hat durch Verschulden Anlass zum Austritt gegeben. -/
  | anlassZumAustritt
  /-- Z 4: Kündigung des provisorischen Dienstverhältnisses durch den Dienstgeber ohne einen Grund nach § 10
      Abs 4 Z 1, 3 oder 4. -/
  | kuendigungOhneVorwurf
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer Tätigkeit nach der Auflösung (§ 20 Abs 3a, 3b). -/
inductive Folgetaetigkeit where
  /-- Das Verbot greift nicht (außerhalb der Frist oder Tatbestand nicht erfüllt). -/
  | nichtErfasst
  /-- Das Verbot ist erfüllt, aber wegen einer Ausnahme des Abs 3b nicht anzuwenden. -/
  | ausgenommen (a : Ausnahme)
  /-- Das Verbot gilt; bei Zuwiderhandeln ist diese Konventionalstrafe in Cent zu zahlen. -/
  | verbotenMitStrafe (konventionalstrafe : Nat)
  deriving DecidableEq, Repr

/-- Sachverhalt für § 20 Abs 3a und 3b BDG. Die Wertungen (Einfluss, Vertrauen, Fortkommen) liefert der Aufrufer. -/
structure Wartefrist where
  /-- Tag der Auflösung des Dienstverhältnisses. -/
  aufloesung : Datum
  /-- Tag, an dem die Tätigkeit ausgeübt werden soll. -/
  taetigkeitAm : Datum
  /-- Der Rechtsträger unterliegt der Kontrolle des Rechnungshofs (oder einer vergleichbaren Einrichtung). -/
  rechtstraegerUnterRechnungshof : Bool
  /-- Die dienstlichen Entscheidungen der letzten zwölf Monate hatten maßgeblichen Einfluss (Wertung). -/
  massgeblicherEinfluss : Bool
  /-- Die Tätigkeit ist geeignet, das Vertrauen der Allgemeinheit zu beeinträchtigen (Wertung). -/
  vertrauenBeeintraechtigt : Bool
  /-- Monatsbezug für den letzten Monat des Dienstverhältnisses in Cent. -/
  monatsbezug : Nat
  /-- Das Fortkommen wird unbillig erschwert (Wertung, Abs 3b Z 1). -/
  fortkommenUnbillig : Bool
  /-- Der Dienstgeber hat schuldhaft Anlass zum Austritt gegeben (Abs 3b Z 3). -/
  anlassZumAustritt : Bool
  /-- Kündigungsgrund, wenn der Dienstgeber das provisorische Dienstverhältnis gekündigt hat (Abs 3b Z 4);
      `none` heißt: Der Dienstgeber hat nicht gekündigt (die Auflösung beruht auf anderem, etwa Austritt oder Entlassung). -/
  kuendigungDurchDienstgeber : Option Kuendigungsgrund

/-- Liegt der Tag der Tätigkeit in den sechs Monaten nach der Auflösung: nach der Auflösung und spätestens an dem
    Tag, der sechs Monate später dieselbe Zahl trägt? (Anlehnung an § 32 Abs 2 AVG.) -/
def inWartefrist (aufloesung taetigkeit : Datum) : Bool :=
  lt aufloesung taetigkeit && le taetigkeit (plusMonate aufloesung 6)

/-- § 20 Abs 3a und 3b BDG: Ist die Tätigkeit verboten, ausgenommen oder nicht erfasst? `hbgTag` ist die tägliche
    Höchstbeitragsgrundlage nach § 45 ASVG in Cent. Die Reihenfolge der Ausnahmen folgt den Ziffern des Abs 3b. Bei
    einer Kündigung ohne angegebenen Grund ist `sonstiger` einzusetzen.

    @key p20/abs3a/satz1, p20/abs3a/z1, p20/abs3a/z2, p20/abs3a/s1, p20/abs3b -/
def pruefeFolgetaetigkeit (hbgTag : Nat) (w : Wartefrist) : Folgetaetigkeit :=
  if !(inWartefrist w.aufloesung w.taetigkeitAm && !w.rechtstraegerUnterRechnungshof && w.massgeblicherEinfluss
        && w.vertrauenBeeintraechtigt) then .nichtErfasst
  else if w.fortkommenUnbillig then .ausgenommen .fortkommenErschwert
  else if w.monatsbezug ≤ 20 * hbgTag then .ausgenommen .geringerMonatsbezug
  else if w.anlassZumAustritt then .ausgenommen .anlassZumAustritt
  else if w.kuendigungDurchDienstgeber == some .gesundheit || w.kuendigungDurchDienstgeber == some .bedarfsmangel
          || w.kuendigungDurchDienstgeber == some .sonstiger then .ausgenommen .kuendigungOhneVorwurf
  else .verbotenMitStrafe (3 * w.monatsbezug)

/-- Befund: Greift das Verbot, so beträgt die Konventionalstrafe immer das Dreifache des letzten Monatsbezugs. -/
theorem strafe_ist_dreifacher_monatsbezug (hbg : Nat) (w : Wartefrist) (s : Nat)
    (h : pruefeFolgetaetigkeit hbg w = .verbotenMitStrafe s) : s = 3 * w.monatsbezug := by
  unfold pruefeFolgetaetigkeit at h
  repeat' split at h
  all_goals first | (simp at h; done) | (simp at h; omega)

/-- Befund: Wer höchstens das Zwanzigfache der täglichen Höchstbeitragsgrundlage bezogen hat, zahlt nie eine Strafe. -/
theorem kleiner_bezug_ausgenommen (hbg : Nat) (w : Wartefrist) (h : w.monatsbezug ≤ 20 * hbg) (s : Nat) :
    pruefeFolgetaetigkeit hbg w ≠ .verbotenMitStrafe s := by
  unfold pruefeFolgetaetigkeit
  repeat' split
  all_goals first | (simp; done) | (simp_all; omega)

/-- Beispiel (alle Ausgänge): Auflösung am 31. 8. 2026, Tätigkeit am 15. 11. 2026 (in den sechs Monaten bis 28. 2. 2027,
    dem Tag, den die Klemmregel für den 31. 2. ergibt),
    bei einem Rechtsträger ohne Kontrolle des Rechnungshofs mit maßgeblichem Einfluss. Bei einem Monatsbezug von
    6 000 Euro (600 000 Cent; Schwelle 20 mal 231 Euro gleich 4 620 Euro) sind 18 000 Euro Konventionalstrafe fällig; bei
    4 000 Euro ist der Beamte ausgenommen; am 1. 3. 2027 ist die Frist vorbei. -/
example :
    let w : Wartefrist := ⟨⟨2026, 8, 31⟩, ⟨2026, 11, 15⟩, false, true, true, 600000, false, false, none⟩
    pruefeFolgetaetigkeit ASVG.Beitragsgrundlage.hbgTag2026 w = .verbotenMitStrafe 1800000 ∧
    pruefeFolgetaetigkeit ASVG.Beitragsgrundlage.hbgTag2026 { w with monatsbezug := 400000 } = .ausgenommen .geringerMonatsbezug ∧
    pruefeFolgetaetigkeit ASVG.Beitragsgrundlage.hbgTag2026 { w with taetigkeitAm := ⟨2027, 3, 1⟩ } = .nichtErfasst ∧
    pruefeFolgetaetigkeit ASVG.Beitragsgrundlage.hbgTag2026 { w with fortkommenUnbillig := true } = .ausgenommen .fortkommenErschwert ∧
    pruefeFolgetaetigkeit ASVG.Beitragsgrundlage.hbgTag2026 { w with anlassZumAustritt := true } = .ausgenommen .anlassZumAustritt ∧
    pruefeFolgetaetigkeit ASVG.Beitragsgrundlage.hbgTag2026 { w with kuendigungDurchDienstgeber := some .bedarfsmangel } = .ausgenommen .kuendigungOhneVorwurf ∧
    pruefeFolgetaetigkeit ASVG.Beitragsgrundlage.hbgTag2026 { w with kuendigungDurchDienstgeber := some .pflichtwidrigkeit } = .verbotenMitStrafe 1800000 := by
  decide

/-! ## Austritt (§ 21 BDG) -/

/-- Monatsindex: Jahr mal 12 plus Monat minus 1 (für Rechnen mit Monaten). -/
def monatszahl (jahr monat : Nat) : Nat := jahr * 12 + monat - 1

/-- § 21 Abs 2 BDG: Ende des Dienstverhältnisses durch Austritt als Monatsindex. Die Erklärung wird mit Ablauf des
    Monats wirksam, den der Beamte bestimmt, frühestens mit Ablauf des Monats der Abgabe. Bestimmt er keinen oder
    einen früheren Monat, gilt der Abgabemonat. Die Erklärung ist schriftlich abzugeben (Abs 1).

    @key p21/abs1, p21/abs2/satz1, p21/abs2/satz2 -/
def austrittWirksamMonat (abgabeJahr abgabeMonat : Nat) (gewuenscht : Option (Nat × Nat)) : Nat :=
  let abgabe := monatszahl abgabeJahr abgabeMonat
  match gewuenscht with
  | none => abgabe
  | some (j, m) => max abgabe (monatszahl j m)

/-- Befund: Der Austritt wird nie früher wirksam als mit Ablauf des Abgabemonats. -/
theorem austritt_nie_frueher_als_abgabemonat (j m : Nat) (g : Option (Nat × Nat)) :
    monatszahl j m ≤ austrittWirksamMonat j m g := by
  unfold austrittWirksamMonat
  split
  · exact Nat.le_refl _
  · exact Nat.le_max_left _ _

/-- Beispiele: Erklärung im Jänner 2027 mit Wunsch Ende Mai 2027 wirkt mit Ablauf Mai 2027; mit einem früheren Monat
    oder ohne Angabe mit Ablauf des Jänners 2027. -/
example :
    austrittWirksamMonat 2027 1 (some (2027, 5)) = monatszahl 2027 5 ∧
    austrittWirksamMonat 2027 1 (some (2026, 11)) = monatszahl 2027 1 ∧
    austrittWirksamMonat 2027 1 none = monatszahl 2027 1 := by
  decide

/-- § 21 Abs 3: Letzter Monat (Monatsindex), in dem die Erklärung ohne Zustimmung der Dienstbehörde noch
    widerrufen werden kann: bis spätestens einen Monat vor dem Wirksamwerden.

    @key p21/abs3/satz1 -/
def austrittWiderrufBisMonat (wirksam : Nat) : Nat := wirksam - 1

example : austrittWiderrufBisMonat (monatszahl 2027 5) = monatszahl 2027 4 := by decide

/-- § 21 Abs 4: Für Militärpersonen, Berufsoffiziere und Beamte in einer Unteroffiziersfunktion (`erfasst`) wirkt eine
    Erklärung, die bei Anspruch auf Einsatzzulage abgegeben wird, erst mit Ablauf des Monats, der der Beendigung der
    Verwendung im Einsatz folgt (`einsatzEndeMonat` ist der Monatsindex dieses Endes, `none`, solange er andauert). Ist
    ein späterer Monat bestimmt, bleibt er (Lesart). `none`: der Monat steht noch nicht fest.

    @key p21/abs4/satz1, p21/abs4/z1, p21/abs4/z2, p21/abs4/z3, p21/abs4/s1 -/
def austrittWirksamMonatEinsatz (erfasst einsatzzulageBeiAbgabe : Bool) (einsatzEndeMonat : Option Nat)
    (abgabeJahr abgabeMonat : Nat) (gewuenscht : Option (Nat × Nat)) : Option Nat :=
  let regel := austrittWirksamMonat abgabeJahr abgabeMonat gewuenscht
  if erfasst && einsatzzulageBeiAbgabe then einsatzEndeMonat.map (fun e => max regel (e + 1))
  else some regel

/-- Beispiele: Erklärung im Jänner 2027 mit Einsatzzulage, Einsatzende im März: wirksam mit Ablauf April; ohne
    Einsatzende offen; ohne Zulage oder außerhalb des Personenkreises mit Ablauf Jänner. -/
theorem bdg_einsatz_beispiele :
    austrittWirksamMonatEinsatz true true (some (monatszahl 2027 3)) 2027 1 none = some (monatszahl 2027 4) ∧
    austrittWirksamMonatEinsatz true true (some (monatszahl 2027 3)) 2027 1 (some (2027, 7)) = some (monatszahl 2027 7) ∧
    austrittWirksamMonatEinsatz true true none 2027 1 none = none ∧
    austrittWirksamMonatEinsatz true false none 2027 1 none = some (monatszahl 2027 1) ∧
    austrittWirksamMonatEinsatz false true none 2027 1 none = some (monatszahl 2027 1) := by
  decide

/-- § 21 Abs 3 Satz 2: Ist der Widerruf wirksam? Bis zum Monat `austrittWiderrufBisMonat` ohne weiteres, später nur mit
    ausdrücklicher Zustimmung der Dienstbehörde.

    @key p21/abs3/satz2 -/
def austrittWiderrufWirksam (wirksam widerrufMonat : Nat) (zustimmung : Bool) : Bool :=
  zustimmung || decide (widerrufMonat ≤ austrittWiderrufBisMonat wirksam)

/-- Beispiele: Wirksamkeit mit Ablauf Mai 2027: Widerruf im April wirkt, im Mai nur mit Zustimmung. -/
theorem bdg_austritt_widerruf_beispiele :
    austrittWiderrufWirksam (monatszahl 2027 5) (monatszahl 2027 4) false = true ∧
    austrittWiderrufWirksam (monatszahl 2027 5) (monatszahl 2027 5) false = false ∧
    austrittWiderrufWirksam (monatszahl 2027 5) (monatszahl 2027 5) true = true := by
  decide


/-! ## Beamte des Ruhestandes (§ 20 Abs 2 Z 2 BDG) -/

/-- § 20 Abs 2 Z 2 BDG: Wird das Dienstverhältnis eines Beamten des Ruhestandes durch die Verurteilung wegen
    vorsätzlicher Handlungen aufgelöst? Angaben in Monaten Freiheitsstrafe. `rechtsfolgeNachgesehen` heißt: Das
    Gericht hat die Rechtsfolge bedingt nachgesehen; `nachsichtWiderrufen`: die Nachsicht wurde widerrufen. Die
    Verurteilung muss durch ein inländisches Gericht und wegen Vorsatzes erfolgt sein.

    @key p20/abs2/satz1, p20/abs2/z2/satz1, p20/abs2/z2/lita, p20/abs2/z2/litb, p20/abs2/z2/s1 -/
def ruhestandAufloesungDurchVerurteilung (inlaendisch vorsaetzlich : Bool) (verhaengtMonate unbedingtMonate : Nat)
    (rechtsfolgeNachgesehen nachsichtWiderrufen : Bool) : Bool :=
  inlaendisch && vorsaetzlich && (12 < verhaengtMonate || 6 < unbedingtMonate) &&
    (!rechtsfolgeNachgesehen || nachsichtWiderrufen)

/-- Befund: Wer zu höchstens einem Jahr verurteilt wurde und höchstens sechs Monate davon unbedingt, verliert das
    Dienstverhältnis nicht; bei einer bedingt nachgesehenen Rechtsfolge auch nicht, solange die Nachsicht nicht
    widerrufen wird. -/
theorem ruhestand_aufloesung_nur_ohne_nachsicht (v u : Nat) (h : 12 < v ∨ 6 < u) :
    ruhestandAufloesungDurchVerurteilung true true v u true false = false ∧
    ruhestandAufloesungDurchVerurteilung true true v u true true = true ∧
    ruhestandAufloesungDurchVerurteilung true true v u false false = true ∧
    ruhestandAufloesungDurchVerurteilung false true v u false false = false ∧
    ruhestandAufloesungDurchVerurteilung true false v u false false = false := by
  rcases h with h | h <;> simp [ruhestandAufloesungDurchVerurteilung, h]

/-- Beispiele: 13 Monate (bedingt) lösen auf; 12 Monate mit 6 unbedingt nicht; 12 Monate mit 7 unbedingt ja. -/
example :
    ruhestandAufloesungDurchVerurteilung true true 13 0 false false = true ∧
    ruhestandAufloesungDurchVerurteilung true true 12 6 false false = false ∧
    ruhestandAufloesungDurchVerurteilung true true 12 7 false false = true := by
  decide

/-- Grenzen: § 200 StGB zählt nicht, das Sechsfache des Referenzbetrags lässt den Ersatz entfallen und ein Cent mehr nicht,
    die Wartefrist reicht bis zum gleich bezifferten Tag sechs Monate später, der Monatsbezug bis zum Zwanzigfachen der
    Höchstbeitragsgrundlage ist ausgenommen, und der Monatsindex zählt zwölf Monate je Jahr. -/
theorem bdg_aufloesung_grenzen :
    StgbDelikt.erfasst (.paragraf 200) = false ∧ StgbDelikt.erfasst (.paragraf 201) = true ∧
    ausbildungskostenErsatz .austritt none 600000 100000 0 false false = 0 ∧
    ausbildungskostenErsatz .austritt none 600001 100000 0 false false = 600001 ∧
    inWartefrist ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = true ∧ inWartefrist ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = false ∧
    pruefeFolgetaetigkeit 100 ⟨⟨2027, 1, 15⟩, ⟨2027, 3, 1⟩, false, true, true, 2000, false, false, none⟩ =
      .ausgenommen .geringerMonatsbezug ∧
    pruefeFolgetaetigkeit 100 ⟨⟨2027, 1, 15⟩, ⟨2027, 3, 1⟩, false, true, true, 2001, false, false, none⟩ =
      .verbotenMitStrafe 6003 ∧
    monatszahl 2027 5 = 24328 := by
  decide

end AustrianLawLean.BDG.Aufloesung
