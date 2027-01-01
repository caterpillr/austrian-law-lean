import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Landesbetreuungsgesetz: Zielgruppe, Anspruch, Einschränkung, Kostenersatz

**Stand 1. Jänner 2027:** LGBl. Nr. 104/2026 gibt dem Gesetz den Titel Burgenländisches Grundversorgungsgesetz und ordnet
die Paragraphen neu. Die Nummern §§ 2, 5a, 11 und 11a tragen seither anderen oder keinen Text (§ 2 LBG40029967: Sprache;
§ 11 LBG40029977: Massenfluchtbewegungen; §§ 5a LBG40029971 und 11a LBG40029978 ohne Text im RIS). Die Regeln ab 2027
rechnet `BgldLBetrG.Grundversorgung2027`; dieses Modul bleibt für die Fassung bis 31. Dezember 2026.

Fassung: RIS, Gesetzesnummer 20000587, Dokumentnummer des Gesetzes LBG30000616 (bis 2026), geltende Fassung am 28. Dezember 2026
(zuletzt geändert durch LGBl. Nr. 58/2025). CC BY 4.0.

Zitate (wörtlich, Auszüge):
* **§ 2 Abs 1 (LBG40027540):** „Leistungen nach diesem Landesgesetz stehen hilfs- und schutzbedürftigen Fremden auf Antrag
  oder von Amts wegen zu.“ Schutzbedürftig sind unter anderem „Fremde, die einen Asylantrag gestellt haben“ (Z 1), „Fremde mit
  Aufenthaltsrecht gemäß §§ 8 oder 57 Abs. 1 Z 1 und 2 Asylgesetz 2005“ (Z 2), „während der ersten vier Monate
  nach Asylgewährung“ (Z 5, Asylberechtigte), „Fremde, die Opfer von Straftaten im Zusammenhang mit Menschenhandel sind“ (Z 6).
* **§ 2 Abs 2 (LBG40027540):** „Die Unterstützung für Fremde, die angehalten werden, ruht für die Dauer der behördlichen oder
  gerichtlichen Anhaltung.“
* **§ 2 Abs 3 (LBG40027540):** „Die Unterstützung wird für die Dauer des Verlassens des Bundesgebietes ausgesetzt.“
* **§ 2 Abs 4 (LBG40027540):** „Staatsangehörige von Mitgliedstaaten der Europäischen Union zählen nicht zur Zielgruppe und sind
  jedenfalls von der Grundversorgung gemäß § 4 ausgeschlossen.“
* **§ 2 Abs 5 (LBG40027540):** „Trotz Hilfs- und Schutzbedürftigkeit besteht kein Anspruch auf Grundversorgung für Fremde,
  1. die in einer Betreuungseinrichtung des Bundes oder eines anderen Bundeslandes untergebracht sind; 2. die nach Maßgabe der
  Grundversorgungsvereinbarung von der zuständigen Bundesstelle einem anderen Bundesland als dem Burgenland zur Betreuung
  zugewiesen wurden; 3. die eine Grundversorgungsleistung im Burgenland beantragen, ohne dass die in der Grundversorgungsvereinbarung
  durch die zuständige Bundesstelle vorgesehene Zuweisung vorgenommen oder abgewartet wurde; ausgenommen davon sind Personen, die
  unter die VertriebenenVO fallen; 4. […]“
* **§ 3 Abs 1 (LBG40028466):** „Krankenhilfe ist zu gewähren, wenn keine Pflichtversicherung besteht und keine Mitversicherung
  möglich ist.“ Und: „Die Antragsteller haben im Rahmen ihrer Mitwirkungspflicht die Hilfsbedürftigkeit der Behörde glaubhaft zu machen.“
* **§ 3 Abs 2 (LBG40028466):** „Leistungen der Grundversorgung nach diesem Gesetz sind hilfs- und schutzbedürftigen Fremden zu
  gewähren, die ihren Hauptwohnsitz oder mangels eines solchen ihren Aufenthalt im Burgenland haben.“
* **§ 4 Abs 1 Z 3 (LBG40025829):** „Gewährung eines monatlichen Taschengeldes für Personen in organisierten Quartieren und für
  unbegleitete minderjährige Fremde, ausgenommen bei individueller Unterbringung;“
* **§ 4 Abs 3 (LBG40025829):** „Fremde gemäß § 2 Abs. 1 haben ihre Einkommens- und Vermögensverhältnisse vor Gewährung von
  Leistungen gemäß Abs. 1 bekannt zu geben oder jede Änderung […] unverzüglich anzuzeigen.“
* **§ 5 Abs 1 (LBG40027542):** „Die durch Verletzung der im § 4 Abs. 3 bestimmten Anzeigepflicht zu Unrecht empfangenen Leistungen
  sind von der oder dem Hilfeempfangenden rückzuerstatten.“ Und: „Besteht kein Anspruch auf Taschengeld können die laufenden
  Leistungen im Ausmaß von bis zu 20% und das Bekleidungsgeld einbehalten werden.“
* **§ 5a Abs 1 (LBG40027548):** „Die Leistungen für Fremde oder deren Angehörige können nach Wahrung des Parteiengehörs
  eingeschränkt oder eingestellt werden, wenn diese 1. die Aufrechterhaltung der Ruhe, Ordnung oder Sicherheit in einer Unterkunft
  durch ihr Verhalten wiederholt nachhaltig gefährden oder sich wiederholt ungebührlich verhalten; […] 2. wegen einer […]
  strafbaren Handlung verurteilt worden sind, die einen Ausschließungsgrund gemäß § 6 Abs. 1 Z 4 Asylgesetz 2005 darstellen
  kann; 3. trotz Aufforderung nicht an der Feststellung ihrer Identität oder ihrer Hilfsbedürftigkeit mitwirken […]; 4. einen
  weiteren Asylantrag innerhalb von sechs Monaten nach rechtskräftigem Abschluss ihres früheren Asylverfahrens eingebracht haben;
  5. mehr als drei Tage nicht in dem von der Grundversorgungsstelle zugewiesenen Quartier aufhältig sind oder sich dort nicht
  regelmäßig aufhalten; […]“
* **§ 5a Abs 2 (LBG40027548), gekürzt:** „bei einer Abwesenheitsdauer von mehr als einer Woche grundsätzlich von nicht gegebener
  Hilfsbedürftigkeit auszugehen ist.“
* **§ 5a Abs 5 (LBG40027548):** „Die Einschränkung und Einstellung von Grundversorgungsleistungen hat unter Berücksichtigung der
  besonderen Situation der Fremden verhältnismäßig zu erfolgen. Durch die Einschränkung oder Einstellung der Leistungen darf die
  medizinische Notversorgung der Fremden nicht gefährdet werden […].“
* **§ 5a Abs 6 (LBG40027548):** „Fremden im Sinne des § 2 Abs. 1 Z 1, die Angebote des Landes oder der Gemeinden zur Erbringung
  von gemeinnützigen Hilfstätigkeiten gemäß § 6 Abs. 1 Z 2 zweimal verweigert haben, sind Leistungen der Grundversorgung einzustellen.“
* **§ 11 Abs 3 und 4 (LBG40017535):** „Bei antragsgemäßer Bewilligung ist nur über Verlangen der Betroffenen ein Bescheid zu
  erlassen.“ Und: „Gleiches gilt für eine Einschränkung oder einen Entzug von Grundversorgungsleistungen.“ (gemeint ist die
  bescheidmäßige Absprache, Abs 4 Satz 1 und 2)
* **§ 11a Abs 1 (LBG40027545):** Die unentgeltliche Rechtsvertretung kann in Anspruch genommen werden, wenn „der hilfs- und schutzbedürftige Fremde nicht über ausreichende finanzielle Mittel verfügt“, „ein Rechtsmittel nicht offenkundig aussichtlos ist“ und „eine Rechtsvertretung im Rechtsmittelweg zur zweckentsprechenden Rechtsverfolgung vorgesehen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 in der Normsuche der RIS-Judikatur (VwGH, VfGH, LVwG) mit ‚Bgld. LBetreuG‘: beim VwGH acht Rechtssätze aus zwei Entscheidungen, bei VfGH und LVwG keine Treffer.

* **VwGH 2008/10/0001, 15. Dezember 2011, ECLI:AT:VWGH:2011:2008100001.X01.** Subsidiär Schutzberechtigte wurden auf die Leistungen
  des § 4 Abs 1 verwiesen. Der Rechtssatz sagt, dass der Gesetzgeber »subsidiär Schutzberechtigte unter Ausschluss eines Anspruchs
  nach dem Bgld SHG 2000 auf jene Leistungen verweist, die gemäß § 4 Abs. 1 Bgld LBetreuG 2006 gewährt werden«.
* **VwGH Ra 2017/10/0134, 29. November 2018.** Die Hilfsbedürftigkeit ist Voraussetzung im Landesgesetz und im Sozialhilferecht.

Beide Entscheidungen betreffen frühere Fassungen; zu den modellierten Regeln des heutigen Wortlauts wurde nichts gefunden.

## Geltungsbeginn

Die Fassung gilt bis 31. Dezember 2026; ab dem 1. Jänner 2027 gilt LGBl. Nr. 104/2026, siehe `BgldLBetrG.Grundversorgung2027`. Für
Kostenersatz, Rückerstattung, Kürzung und Entzug bei Leistungen, die vor 2027 gewährt wurden, gilt nach dessen § 22 Abs 3 weiter diese
Fassung; die Funktionen hier sind dann mit einem Tag bis 31. Dezember 2026 auszuwerten (`anwendbaresRecht` dort). Ab 2027 antworten sie
`offen` bzw. `none`.

Jede Funktion hat einen Stichtag: § 2 und § 3 seit 1. September 2025 (§ 2 allein seit 21. Dezember 2024), § 4 seit 3. Oktober 2023,
§ 5, § 5a und § 11a seit 21. Dezember 2024, § 11 seit 5. Dezember 2015. Vor dem Stichtag und ab dem 1. Jänner 2027 antwortet das Modell `offen` oder `none`.
Die früheren Fassungen (ab 1. September 2006) sind nicht verglichen.

## Befunde

* **Ausschluss geht vor (`ausschluss_geht_vor`):** EU-Staatsangehörige haben keinen Anspruch, auch bei sicherer Hilfsbedürftigkeit
  (§ 2 Abs 4).
* **Ruhen und Ausreise (`ruhen_nie_anspruch`, `ausreise_nie_anspruch`):** Während der Anhaltung ruht die Unterstützung, während
  eines Auslandsaufenthalts ist sie ausgesetzt. Ist Österreich zur Rücknahme verpflichtet, ist bei der Rückkehr neu zu prüfen (§ 2 Abs 3).
* **Nicht abschiebbar (§ 2 Abs 5 Z 4):** Anders als in Niederösterreich schließt das Fehlen einer Feststellung der Fremdenpolizei
  nicht aus. Der Wortlaut verlangt eine Feststellung „dass b) die Nichtabschiebbarkeit … schuldhaft herbeigeführt wurde“; das Modell
  liest ihn so, dass nur die festgestellte Schuld ausschließt. Die vierwöchige Ausreisebereitschaft ist Teil der Wertung.
* **Vier Monate (`vier_monate_grenze`):** Gezählt in vollendeten Monaten; das ist eine Lesart.
* **Abwesenheit (`mehr_als_drei_tage`):** Im ersten Fall des § 5a Abs 1 Z 5 erst beim vierten Tag; daneben genügt ein nicht regelmäßiger Aufenthalt.
* **Zwei Verweigerungen (`zweimal_ist_einstellung`):** Die Pflicht zur Einstellung nach § 5a Abs 6 trifft nur Asylwerber und erst
  nach der zweiten Verweigerung.
* **Einbehalt (`einbehalt_hoechstens_20_prozent`):** Ohne Taschengeldanspruch höchstens 20 % der laufenden Leistungen; die Abrundung
  auf ganze Cent ist eine Lesart. Das Bekleidungsgeld kann zusätzlich einbehalten werden.

**Annahmen:** Tatsachen sind Eingaben, Wertungen (hilfsbedürftig, schuldhaft, aussichtslos) haben keine stille Voreinstellung.

## Nicht modelliert

* § 2 Abs 1 Z 4 und Z 7 nur als Schutzgrund, ohne ihre Einzelheiten.
* Befugnisgründe des § 5a Abs 1 Z 1 bis 4 und 6; bei den Regeln zur Wiederaufnahme und zum Quartierbedarf (§ 5a Abs 2 bis 4)
  nur die Regelvermutung im Anspruch.
* Einkommens- und Vermögensanrechnung und Kostenersatz (§ 5 Abs 3 bis 5), Höchstsätze und Freibetrag (§ 9), Krankenhilfe (§ 3 Abs 1).
* Parteiengehör, Verhältnismäßigkeit und Notversorgung (§ 5a Abs 1 und 5) bei den Befugnisgründen; § 11a Abs 2.
* §§ 6 bis 8, 10, 12 (Beschäftigung, Minderjährige, Massenflucht, Datenschutz, Verweise).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 1 bis 5, § 3 Abs 1 und 2, § 4 Abs 1 Z 3, § 5 Abs 1, § 5a Abs 1 und 6, § 11a Bgld. LBetreuG | `ausschluss_geht_vor`, `vier_monate_grenze`, `mehr_als_drei_tage`, `zweimal_ist_einstellung`, `einbehalt_hoechstens_20_prozent`

namespace AustrianLawLean.BgldLBetrG.Gesetz

open Grundlagen.Wertung Grundlagen.Wertung.Wertung
open Grundlagen

/-- Schutzgrund nach § 2 Abs 1 Z 1 bis 7 (Tatsachen, keine Wertung). `keiner` steht für keine der Gruppen. -/
inductive Schutzgrund where
  /-- Z 1: Asylantrag gestellt, noch nicht rechtskräftig abgesprochen. -/
  | asylverfahren
  /-- Z 2: Aufenthaltsrecht nach §§ 8 oder 57 Abs 1 Z 1 und 2 AsylG 2005 (oder Verordnung nach § 62). -/
  | aufenthaltsrecht
  /-- Z 3: ohne Aufenthaltsrecht, aber nicht abschiebbar . -/
  | nichtAbschiebbar
  /-- Z 4: Schubhaft nach einer Asylentscheidung oder § 77 FPG oder bis zur Effektuierung der Außerlandesbringung. -/
  | schubhaftOderEffektuierung
  /-- Z 5: Asylberechtigte, `monate` vollendete Monate nach Asylgewährung (Lesart: vollendete Monate). -/
  | asylberechtigt (monate : Nat)
  /-- Z 6: Opfer von Straftaten im Zusammenhang mit Menschenhandel. -/
  | menschenhandelOpfer
  /-- Z 7: aus der Ukraine vertriebene Drittstaatsangehörige mit gestatteter Durchreise. -/
  | ukraineDurchreise
  /-- Kein Schutzgrund nach § 2 Abs 1. -/
  | keiner
  deriving DecidableEq, Repr

/-- Steht der Schutzgrund aus den Tatsachen fest? Asylberechtigte nur in den ersten vier vollendeten Monaten (Z 5). -/
def schutzgrundFeststehend : Schutzgrund → Bool
  | .asylverfahren => true
  | .aufenthaltsrecht => true
  | .nichtAbschiebbar => true
  | .schubhaftOderEffektuierung => true
  | .asylberechtigt monate => decide (monate < 4)
  | .menschenhandelOpfer => true
  | .ukraineDurchreise => true
  | .keiner => false

/-- Die Tatsachen eines Falls. Jedes Feld ist eine Pflichtangabe; es gibt keine stille Voreinstellung. -/
structure Fall where
  /-- § 2 Abs 1: Schutzgrund. -/
  schutz : Schutzgrund
  /-- § 2 Abs 4: Staatsangehörige eines Mitgliedstaates der EU. -/
  euStaat : Bool
  /-- § 2 Abs 2: behördlich oder gerichtlich angehalten. -/
  angehalten : Bool
  /-- § 2 Abs 3: Bundesgebiet verlassen. -/
  ausgereist : Bool
  /-- § 2 Abs 5 Z 1: in einer Betreuungseinrichtung des Bundes oder eines anderen Bundeslandes untergebracht. -/
  betreuungAnders : Bool
  /-- § 2 Abs 5 Z 2: nach der Grundversorgungsvereinbarung einem anderen Bundesland zugewiesen. -/
  zugewiesenAnders : Bool
  /-- § 2 Abs 5 Z 3: Leistung beantragt, ohne dass die Zuweisung vorgenommen oder abgewartet wurde. -/
  ohneZuweisung : Bool
  /-- § 2 Abs 5 Z 3 (Ausnahme): unter die VertriebenenVO fallend. -/
  vertriebenenVO : Bool
  /-- § 3 Abs 2: Hauptwohnsitz oder mangels eines solchen Aufenthalt im Burgenland. -/
  imBurgenland : Bool
  /-- § 2 Abs 5 Z 4 (nur Z 3): Die Fremdenpolizeibehörde hat festgestellt oder mitgeteilt, dass die Nichtabschiebbarkeit
      schuldhaft herbeigeführt wurde. Lesart des Wortlauts („eine entsprechende Feststellung … getroffen wurde, dass b) …“). -/
  schuldhaftFestgestellt : Wertung
  /-- § 3 Abs 1: Hilfsbedürftigkeit ist eine Wertung und bleibt bis zur Entscheidung `offen`, wenn nichts anderes feststeht. -/
  hilfsbeduerftig : Wertung
  /-- § 3 Abs 3: Die regelmäßige Anwesenheit an der bekannten Aufenthaltsadresse ist glaubhaft, oder eine Änderung der
      Adresse wird bekannt gegeben. -/
  anwesenheitOderMeldung : Wertung
  /-- § 5a Abs 2 und 3: Ansuchen um Wiederaufnahme, nachdem das Quartier ohne Angabe von Gründen länger als eine Woche
      verlassen war („grundsätzlich von nicht gegebener Hilfsbedürftigkeit auszugehen“). -/
  wiederaufnahmeNachEinerWoche : Bool
  /-- § 5a Abs 4: Dasselbe Quartier trotz Belehrung und einmaliger Wiederholung des Angebots abgelehnt („grundsätzlich von
      keinem Quartierbedarf“). -/
  quartierZweimalAbgelehnt : Bool

/-- § 5a Abs 2 und 4: Die gesetzliche Regel („grundsätzlich“ verneint) lässt Ausnahmen; das Modell sagt dann höchstens `offen`.
    Abs 4 betrifft den Quartierbedarf; was er für die übrige Grundversorgung bedeutet, sagt der Text nicht. -/
def regelVermutungGegen (f : Fall) : Wertung :=
  if f.wiederaufnahmeNachEinerWoche || f.quartierZweimalAbgelehnt then offen else ja

/-- § 2 Abs 4 und Abs 5 Z 1 bis 3: Ausschluss aus den Tatsachen. Die VertriebenenVO-Ausnahme gilt nur für Z 3. -/
def ausschlussFeststeht (f : Fall) : Bool :=
  f.euStaat || f.betreuungAnders || f.zugewiesenAnders || (f.ohneZuweisung && !f.vertriebenenVO)

/-- Ab dem 1. Jänner 2027 gilt das Gesetz in der Fassung des LGBl. Nr. 104/2026 (`BgldLBetrG.Grundversorgung2027`). -/
def ende : Datum := ⟨2027, 1, 1⟩

/-- Liegt der Stichtag außerhalb der modellierten Fassung, die seit `seit` und bis 31. Dezember 2026 gilt? -/
def ausserhalb (stichtag seit : Datum) : Bool := Datum.lt stichtag seit || Datum.le ende stichtag

/-- Seit diesem Tag gilt § 3 in der modellierten Fassung (LBG40028466); § 2 gilt seit 21. Dezember 2024 (LBG40027540). -/
def stand2und3 : Datum := ⟨2025, 9, 1⟩

/-- § 5a (LBG40027548) gilt seit 21. Dezember 2024. -/
def stand5a : Datum := ⟨2024, 12, 21⟩

/-- § 4 (LBG40025829) gilt seit 3. Oktober 2023. -/
def stand4 : Datum := ⟨2023, 10, 3⟩

/-- § 5 (LBG40027542) und § 11a (LBG40027545) gelten seit 21. Dezember 2024. -/
def stand5 : Datum := ⟨2024, 12, 21⟩

/-- § 11 (LBG40017535) gilt seit 5. Dezember 2015. -/
def stand11 : Datum := ⟨2015, 12, 5⟩

/-- § 2 Abs 1 bis 5 und § 3 Abs 2: Anspruch auf Grundversorgung am Tag `tag`. Vor `stand2und3` antwortet das Modell nicht
    (`offen`). Ein feststehender Ausschluss, ein Ruhen oder eine Ausreise ergibt `nein`; kein Schutzgrund ebenfalls, denn § 2
    Abs 1 nennt die Gruppen. Bei Z 3 schließt die festgestellte schuldhafte Nichtabschiebbarkeit aus (§ 2 Abs 5 Z 4). Sonst
    entscheidet die Hilfsbedürftigkeit; nach § 5a Abs 2 und 4 höchstens `offen`. -/
def anspruch (stichtag : Datum) (f : Fall) : Wertung :=
  if ausserhalb stichtag stand2und3 then offen
  else if ausschlussFeststeht f || f.angehalten || f.ausgereist || !f.imBurgenland
      || !schutzgrundFeststehend f.schutz then nein
  else if f.schutz = .nichtAbschiebbar then
    und (nicht f.schuldhaftFestgestellt) (und f.anwesenheitOderMeldung (und f.hilfsbeduerftig (regelVermutungGegen f)))
  else und f.anwesenheitOderMeldung (und f.hilfsbeduerftig (regelVermutungGegen f))

/-- Ein Tag im geltenden Stand, für die Beispiele. -/
def heute : Datum := ⟨2026, 12, 28⟩

/-- **Satz (Ausschluss geht vor):** Ein EU-Staatsangehöriger hat seit `stand2und3` keinen Anspruch, auch wenn er alle anderen
    Voraussetzungen erfüllt und sicher hilfsbedürftig ist. -/
theorem ausschluss_geht_vor (stichtag : Datum) (ht : ausserhalb stichtag stand2und3 = false) (f : Fall) (h : f.euStaat = true) :
    anspruch stichtag f = nein := by
  simp [anspruch, ausschlussFeststeht, ht, h]

/-- Beispiel: Ein Asylwerber im Burgenland, nicht angehalten, nicht ausgereist, hilfsbedürftig: Anspruch steht zu. -/
def beispielAsylwerber : Fall :=
  { schutz := .asylverfahren, euStaat := false, angehalten := false, ausgereist := false,
    betreuungAnders := false, zugewiesenAnders := false, ohneZuweisung := false, vertriebenenVO := false,
    imBurgenland := true, schuldhaftFestgestellt := .nein, hilfsbeduerftig := .ja, anwesenheitOderMeldung := .ja,
    wiederaufnahmeNachEinerWoche := false, quartierZweimalAbgelehnt := false }

example : anspruch heute beispielAsylwerber = ja := by decide
example : anspruch heute { beispielAsylwerber with anwesenheitOderMeldung := nein } = nein := by decide

/-- Grenze des Stands: am 31. August 2025 offen, ab 1. September 2025 nach dem Text. -/
example : anspruch ⟨2025, 8, 31⟩ beispielAsylwerber = offen ∧ anspruch ⟨2025, 9, 1⟩ beispielAsylwerber = ja := by decide

/-- § 5a Abs 2 und 4: Die Regelvermutung gegen den Anspruch macht aus einem sicheren `ja` ein `offen`, ein `nein` bleibt. -/
example : anspruch heute { beispielAsylwerber with wiederaufnahmeNachEinerWoche := true } = offen ∧
    anspruch heute { beispielAsylwerber with quartierZweimalAbgelehnt := true } = offen ∧
    anspruch heute { beispielAsylwerber with quartierZweimalAbgelehnt := true, hilfsbeduerftig := nein } = nein := by decide

/-- Beispiel für den Ausschluss: ein EU-Staatsangehöriger mit sonst gleichen Tatsachen. -/
example : anspruch heute { beispielAsylwerber with euStaat := true } = nein := by decide

/-- § 2 Abs 5 Z 4: Die festgestellte schuldhafte Nichtabschiebbarkeit schließt aus, nicht festgestellt bleibt der Anspruch. -/
example : anspruch heute { beispielAsylwerber with schutz := .nichtAbschiebbar, schuldhaftFestgestellt := ja } = nein ∧
    anspruch heute { beispielAsylwerber with schutz := .nichtAbschiebbar } = ja ∧
    anspruch heute { beispielAsylwerber with schutz := .nichtAbschiebbar, schuldhaftFestgestellt := offen } = offen := by decide

example : anspruch heute { beispielAsylwerber with schutz := .nichtAbschiebbar, anwesenheitOderMeldung := nein } = nein ∧
    anspruch heute { beispielAsylwerber with schutz := .nichtAbschiebbar, hilfsbeduerftig := nein } = nein := by decide

/-- **Satz (Ruhen):** Während der Anhaltung ist der Anspruch seit `stand2und3` `nein`, auch bei sicherer Hilfsbedürftigkeit
    (§ 2 Abs 2). Es ist ein Ruhen, nicht das Ende des Anspruchs; das Modell sagt nur über den jeweiligen Zeitpunkt. -/
theorem ruhen_nie_anspruch (stichtag : Datum) (ht : ausserhalb stichtag stand2und3 = false) (f : Fall) (h : f.angehalten = true) :
    anspruch stichtag f = nein := by
  simp [anspruch, ht, h]

/-- **Satz (Auslandsaufenthalt):** Während der Ausreise ist der Anspruch ebenfalls `nein` (§ 2 Abs 3). -/
theorem ausreise_nie_anspruch (stichtag : Datum) (ht : ausserhalb stichtag stand2und3 = false) (f : Fall) (h : f.ausgereist = true) :
    anspruch stichtag f = nein := by
  simp [anspruch, ht, h]

/-- **Satz (Vier Monate):** Mit drei vollendeten Monaten ist eine Asylberechtigte in der Zielgruppe, mit vier nicht mehr. -/
theorem vier_monate_grenze : schutzgrundFeststehend (.asylberechtigt 3) = true ∧
    schutzgrundFeststehend (.asylberechtigt 4) = false := by
  decide

/-- Beispiel an der Grenze: drei vollendete Monate noch im Schutz, vier nicht mehr. -/
example : anspruch heute { beispielAsylwerber with schutz := .asylberechtigt 3 } = ja := by decide
example : anspruch heute { beispielAsylwerber with schutz := .asylberechtigt 4 } = nein := by decide

/-- § 5a Abs 1 Z 5: Die Befugnis hat zwei Fälle: mehr als drei Tage nicht im Quartier, oder sich dort nicht regelmäßig
    aufhalten (Wertung). `ja` heißt nur, dass der Grund vorliegt; Parteiengehör, Verhältnismäßigkeit und Notversorgung
    (Abs 1 und 5) sind nicht geprüft. Vor `stand5a` offen. -/
def abwesenheitBefugnis (stichtag : Datum) (tage : Nat) (nichtRegelmaessig : Wertung) : Wertung :=
  if ausserhalb stichtag stand5a then offen else oder (ofBool (decide (tage > 3))) nichtRegelmaessig

/-- **Satz (mehr als drei Tage):** Bei regelmäßigem Aufenthalt genügen drei Tage nicht, vier schon; der zweite Fall gilt unabhängig von den Tagen. -/
theorem mehr_als_drei_tage : abwesenheitBefugnis heute 3 nein = nein ∧ abwesenheitBefugnis heute 4 nein = ja ∧
    abwesenheitBefugnis heute 2 ja = ja ∧ abwesenheitBefugnis ⟨2024, 12, 20⟩ 4 nein = offen := by
  decide

/-- § 5a Abs 6: Für Fremde im Sinne des § 2 Abs 1 Z 1 (Asylwerber) sind Leistungen nach zweimaliger Verweigerung gemeinnütziger
    Hilfstätigkeiten einzustellen. Abs 5 gilt sinngemäß: `abs5Gewahrt` steht dafür, dass die Einstellung verhältnismäßig ist und
    die medizinische Notversorgung wahrt. `ja` heißt: Diese Pflicht besteht. `nein` wegen `abs5Gewahrt` betrifft nur die geplante
    Art der Einstellung; eine Einstellung, die Abs 5 wahrt, bleibt nach Abs 6 Pflicht. -/
def einstellungPflicht (stichtag : Datum) (asylwerber : Bool) (verweigerungen : Nat) (abs5Gewahrt : Wertung) : Wertung :=
  if ausserhalb stichtag stand5a then offen else und (ofBool (asylwerber && decide (verweigerungen ≥ 2))) abs5Gewahrt

/-- **Satz (Zweimal):** Eine einmalige Verweigerung verpflichtet noch nicht, die zweite schon, und nur bei Asylwerbern. -/
theorem zweimal_ist_einstellung : einstellungPflicht heute true 1 ja = nein ∧ einstellungPflicht heute true 2 ja = ja ∧
    einstellungPflicht heute false 2 ja = nein ∧ einstellungPflicht heute true 2 offen = offen := by
  decide

example : einstellungPflicht ⟨2024, 12, 20⟩ true 2 ja = offen := by decide

/-- § 4 Abs 1 Z 3 (Lesart: die Ausnahme „bei individueller Unterbringung“ gilt für beide Gruppen): Taschengeld wird gewährt. -/
def taschengeld (stichtag : Datum) (organisiert unbegleitet individuell : Bool) : Wertung :=
  if ausserhalb stichtag stand4 then offen else ofBool ((organisiert || unbegleitet) && !individuell)

/-- Beispiel: Organisiertes Quartier ja, unbegleiteter Minderjähriger in individueller Unterbringung nein; vor dem
    3. Oktober 2023 offen. -/
example : taschengeld heute true false false = ja ∧ taschengeld heute false true true = nein ∧
    taschengeld ⟨2023, 10, 2⟩ true false false = offen := by decide

/-- § 5 Abs 1 letzter Satz: Besteht kein Anspruch auf Taschengeld, dürfen höchstens 20 % der laufenden Leistungen (in Cent,
    abgerundet, Lesart) einbehalten werden. `none`: Die Grenze gilt nicht (Taschengeldanspruch) oder das Modell kennt den Tag
    nicht. Das Bekleidungsgeld kann zusätzlich einbehalten werden. Vorausgesetzt ist eine Rückerstattungsschuld nach § 5 Abs 1; mehr als
    sie darf nicht einbehalten werden (hier nicht gerechnet). -/
def einbehaltHoechstens (stichtag : Datum) (taschengeldAnspruch : Bool) (laufendCent : Nat) : Option Nat :=
  if ausserhalb stichtag stand5 || taschengeldAnspruch then none else some (laufendCent * 20 / 100)

/-- **Satz (20 Prozent als Obergrenze):** Der Höchstbetrag überschreitet nie ein Fünftel der laufenden Leistung. -/
theorem einbehalt_hoechstens_20_prozent (stichtag : Datum) (t : Bool) (x b : Nat) (h : einbehaltHoechstens stichtag t x = some b) :
    5 * b ≤ x := by
  unfold einbehaltHoechstens at h
  split at h
  · exact absurd h (by simp)
  · injection h with h; omega

/-- Seit dem 1. Jänner 2027 antwortet diese Fassung nicht mehr. -/
example : anspruch ⟨2026, 12, 31⟩ beispielAsylwerber = ja ∧ anspruch ⟨2027, 1, 1⟩ beispielAsylwerber = offen ∧
    abwesenheitBefugnis ⟨2027, 1, 1⟩ 4 nein = offen ∧ einbehaltHoechstens ⟨2027, 1, 1⟩ false 1000 = none := by decide

/-- Beispiel an der Grenze: 1 000 Cent ergeben 200 Cent, 1 004 Cent ebenfalls; mit Taschengeldanspruch gilt die Grenze nicht. -/
example : einbehaltHoechstens heute false 1000 = some 200 ∧ einbehaltHoechstens heute false 1004 = some 200 ∧
    einbehaltHoechstens heute true 1000 = none ∧ einbehaltHoechstens ⟨2024, 12, 20⟩ false 1000 = none := by decide

/-- § 11 Abs 3 und 4: Ist ein Bescheid zu erlassen? Jedenfalls bei Einschränkung oder Entzug und wenn eine über die
    Grundversorgung hinausgehende Maßnahme beantragt und nicht gewährt wird; bei antragsgemäßer Bewilligung nur auf Verlangen.
    Für die übrigen Fälle (etwa die ganze Ablehnung) sagt die Bestimmung nichts: `offen`. -/
def bescheidPflicht (stichtag : Datum) (einschraenkungOderEntzug zusatzNichtGewaehrt antragsgemaess verlangt : Bool) : Wertung :=
  if ausserhalb stichtag stand11 then offen
  else if einschraenkungOderEntzug || zusatzNichtGewaehrt then ja
  else if antragsgemaess then ofBool verlangt
  else offen

/-- Beispiel: Antragsgemäße Bewilligung ohne Verlangen kein Bescheid, Einschränkung Bescheid, sonstige Ablehnung offen. -/
example : bescheidPflicht heute false false true false = nein ∧ bescheidPflicht heute true false true false = ja ∧
    bescheidPflicht heute false true true false = ja ∧ bescheidPflicht heute false false false false = offen ∧
    bescheidPflicht ⟨2015, 12, 4⟩ true false true true = offen := by decide

/-- § 11a Abs 1: Die unentgeltliche Rechtsvertretung steht nur Fremden nach § 2 Abs 1 Z 1 (Asylwerber) bei einem Rechtsmittel
    gegen einen Bescheid nach diesem Gesetz zu, und nur bei Mittellosigkeit, nicht offenkundig aussichtslosem Rechtsmittel und
    vorgesehener Vertretung. -/
def rechtsvertretungVoraussetzungen (stichtag : Datum) (schutz : Schutzgrund) (gegenBescheid mittellos : Bool)
    (aussichtslos : Wertung) (vorgesehen : Bool) : Wertung :=
  if ausserhalb stichtag stand5 then offen
  else und (ofBool (decide (schutz = .asylverfahren) && gegenBescheid && mittellos))
    (und (nicht aussichtslos) (ofBool vorgesehen))

/-- Beispiel: Alle drei Voraussetzungen ergeben `ja`; ist die Aussichtslosigkeit offen, bleibt es offen; ohne Mittellosigkeit
    `nein`. -/
example : rechtsvertretungVoraussetzungen heute .asylverfahren true true nein true = ja := by decide
example : rechtsvertretungVoraussetzungen heute .asylverfahren true true offen true = offen := by decide
example : rechtsvertretungVoraussetzungen heute .asylverfahren true false offen true = nein := by decide
example : rechtsvertretungVoraussetzungen heute (.asylberechtigt 1) true true nein true = nein := by decide
example : rechtsvertretungVoraussetzungen ⟨2024, 12, 20⟩ .asylverfahren true true nein true = offen := by decide

end AustrianLawLean.BgldLBetrG.Gesetz
