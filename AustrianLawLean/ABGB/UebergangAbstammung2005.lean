import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.ABGB.UebergangAnknuepfung

/-!
# Übergangsrecht zum Erb- und Abstammungsrecht (BGBl. I Nr. 58/2004, Art. 4 §§ 3 bis 11)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Übergangsbestimmungen in Art. 4 des Bundesgesetzes BGBl. I Nr. 58/2004: § 3 (`NOR40052796`), § 4 (`NOR40052797`), § 5 (`NOR40052798`), § 6 (`NOR40052799`), § 7 (`NOR40052800`), § 9 (`NOR40052802`), § 10 (`NOR40052803`), § 11 (`NOR40052804`). Die RIS-Anmerkung nennt als betroffene Paragraphen unter anderem §§ 137b, 138 bis 138d, 155 bis 159, 161, 163, 163b bis 164d, 180a, 212 bis 214, 281, 283, 568, 569, 584 bis 587, 590, 597 bis 600, 730, 757, 773a, 798a, 799 bis 801, 806, 807, 810, 811, 815, 819, 838a und 853. Die Gesamtfassung und die Rechenregeln der Anknüpfung (`Anwendung`, `nach`, `vor`) stehen in `UebergangAnknuepfung`, das allgemeine Rückwirkungsverbot (§ 5 ABGB) in `EinleitungGeltung`, das Abstammungsrecht selbst in `AbstammungAllgemein`, `AbstammungNichtabstammung`, `VaterschaftAnerkenntnis` und `VaterschaftFeststellung`.

Zitate:
* **Art. 4 § 3 (BGBl. I Nr. 58/2004):** „(1) Es sind anzuwenden: 1. Artikel I Z 27 bis 33 und 36, wenn die letztwillige Verfügung nach dem 31. Dezember 2004 errichtet wurde; 2. Art. I Z 34 und 35, wenn der Erblasser nach dem 31. Dezember 2004 gestorben ist; 3. Art. I Z 38 und 39, wenn das Verlassenschaftsverfahren nach dem 31. Dezember 2004 erstmals bei Gericht oder beim Gerichtskommissär anhängig gemacht wurde, sofern es nicht schon früher eingeleitet hätte werden können; 4. Art. I Z 40 und 41, wenn die Sache nach dem 31. Dezember 2004 anhängig wurde. (2) Sonst sind in diesen Fällen die bisher geltenden Bestimmungen weiter anzuwenden.“
* **Art. 4 § 4 (BGBl. I Nr. 58/2004):** „Vor dem In-Kraft-Treten dieses Bundesgesetzes bestehende Abstammungsverhältnisse bleiben durch das bloße In-Kraft-Treten dieses Bundesgesetzes unberührt.“
* **Art. 4 § 5 (BGBl. I Nr. 58/2004):** „(1) Auf abstammungsrechtliche Fristen, die am Tag des In-Kraft-Tretens dieses Bundesgesetzes noch nicht abgelaufen waren, sind die Bestimmungen dieses Bundesgesetzes anzuwenden. (2) Fristen zur Geltendmachung von abstammungsrechtlichen Ansprüchen, die vor dem In-Kraft-Treten dieses Bundesgesetzes nicht bestanden haben, beginnen frühestens mit dem In-Kraft-Treten dieses Bundesgesetzes zu laufen.“
* **Art. 4 § 6 (BGBl. I Nr. 58/2004):** „(1) Die Wirkungen eines Widerspruchs gegen ein Anerkenntnis sind nach den bisherigen Bestimmungen zu beurteilen, wenn der Widerspruch vor dem In-Kraft-Treten dieses Bundesgesetzes bei Gericht eingelangt ist; ist der Widerspruch nach dem In-Kraft-Treten bei Gericht eingelangt, sind die Bestimmungen in der Fassung dieses Bundesgesetzes anzuwenden. (2) Die Wirksamkeit eines Anerkenntnisses nach § 163e ABGB ist nach den Bestimmungen in der Fassung dieses Bundesgesetzes zu beurteilen, wenn die Urkunde über die Bezeichnung des Anerkennenden als Vater dem Standesbeamten zum Zeitpunkt des In-Kraft-Tretens noch nicht zugekommen ist.“
* **Art. 4 § 7 (BGBl. I Nr. 58/2004):** „In gerichtlichen Abstammungsverfahren, die zum Ablauf des 31. Dezember 2004 noch anhängig sind, sind die bisher geltenden Bestimmungen weiter anzuwenden. Gleiches gilt für die Wirkung der Entscheidung in diesen Verfahren.“
* **Art. 4 § 9 (BGBl. I Nr. 58/2004):** „Soweit in Bundesgesetzen auf die allgemein verbindliche Feststellung der Vaterschaft nach § 163b ABGB Bezug genommen wird, ist darunter die Feststellung der Vaterschaft nach § 138 Abs. 1 Z 2 und 3 ABGB sowie 138a Abs. 1 ABGB zu verstehen.“
* **Art. 4 § 10 (BGBl. I Nr. 58/2004):** „Soweit in Bundesgesetzen der Begriff „Erbserklärung“ verwendet wird, ist darunter ab 1. Jänner 2005 die Erbantrittserklärung zu verstehen.“
* **Art. 4 § 11 (BGBl. I Nr. 58/2004):** „Vom 1. Juli 2004 bis 31. Dezember 2004 gilt hinsichtlich der Bestreitung der Ehelichkeit Folgendes: 1. Das Kind oder der Ehemann der Mutter kann die Ehelichkeit des Kindes binnen Jahresfrist mit Klage bestreiten. 2. Die Frist beginnt mit dem Zeitpunkt, in dem der zur Bestreitung Berechtigte Kenntnis von Umständen erlangt, die für die Abstammung des Kindes von einem anderen Mann sprechen. Sie beginnt für den Ehemann frühestens mit der Geburt des Kindes, für das Kind frühestens mit 1. Juli 2004, sonst mit der Erlangung der Eigenberechtigung. Der Lauf der Frist ist gehemmt, solange der zur Bestreitung Berechtigte innerhalb der letzten sechs Monate der Frist nicht eigenberechtigt war oder durch ein unvorhergesehenes oder unabwendbares Ereignis an der Bestreitung gehindert ist. 3. Die Klage kann auch von oder gegen Rechtsnachfolger erhoben werden. 4. Eine Bestreitung ist nicht zulässig, solange die Abstammung des Kindes von einem anderen Mann feststeht. 5. Wird die Klage zurückgenommen, so ist die Bestreitung als nicht erfolgt anzusehen. 6. Der Jugendwohlfahrtsträger bedarf zu Klagen in Abstammungsangelegenheiten nicht der Genehmigung des Gerichtes. 7. Wird ein Kind vor Ablauf von 300 Tagen nach Scheidung oder Aufhebung oder Nichtigerklärung der Ehe geboren, so wird es ehelich, wenn der frühere Ehemann der Mutter ab dem 1. Juli 2004 die Vaterschaft anerkennt. Für ein solches Kind gelten der § 161 Abs. 2 und 3 ABGB sowie die §§ 162a bis 162d ABGB entsprechend. Hinsichtlich der Obsorge gilt § 166 erster Satz ABGB entsprechend, doch können die Eltern dem Gericht eine Vereinbarung über die Betrauung mit der Obsorge nach § 177 ABGB vorlegen; § 177a Abs. 2 ABGB gilt entsprechend. 8. § 159 Abs. 1 erster und dritter Satz und Abs. 2 ABGB treten mit Ablauf des 30. Juni 2004 außer Kraft; ab diesem Zeitpunkt sind neue Beteiligungen des Staatsanwalts nach Art. 3 § 6 Z 4 der Verordnung über die Angleichung familienrechtlicher Vorschriften, dRGBL. 1943 I S 80, nicht mehr zulässig. 9. In gerichtlichen Abstammungsverfahren, die zum Ablauf des 30. Juni 2004 noch anhängig sind, sind die bisher geltenden Bestimmungen mit Ausnahme der §§ 156, 157, 158 und 159 Abs. 1 zweiter Satz ABGB weiter anzuwenden. Gleiches gilt für die Wirkung der Entscheidung in diesen Verfahren. Klagen des Ehemanns und Klagen oder Anträgen des Staatsanwalts gemäß § 159 ABGB ist, vorbehaltlich des § 156a ABGB, stattzugeben, wenn feststeht, dass das Kind nicht vom Ehemann abstammt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text: `ris.py judikatur "ABGB Art. 4 §…"` für die acht Dokumente dieses Moduls, jeweils 0 Treffer (das RIS ordnet die Übergangsbestimmungen keinem ABGB-Paragraphen als Norm zu). Stichproben mit Suchworten: siehe `UebergangAnknuepfung`; keine betrifft diese Bestimmungen. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 6 Abs 1 unterscheidet den Widerspruch „vor dem In-Kraft-Treten“ und „nach dem In-Kraft-Treten“; für den Widerspruch, der am Tag des Inkrafttretens selbst bei Gericht einlangt, sagt er nichts. Das Modell gibt dort `.ungeregelt` (`widerspruch2005_inkrafttretenstag_luecke`). Ebenso ist offen, ob die Urkunde, die dem Standesbeamten am Tag des Inkrafttretens zukommt, „zum Zeitpunkt des In-Kraft-Tretens noch nicht zugekommen“ ist (§ 6 Abs 2); das Modell rechnet den Tag des Inkrafttretens zur neuen Rechtslage (Annahme).
* § 5 Abs 1 verlangt, dass die Frist „am Tag des In-Kraft-Tretens dieses Bundesgesetzes noch nicht abgelaufen waren“ war. Das Modell nimmt den letzten Tag der Frist als Eingabe und rechnet eine Frist, die am Tag des Inkrafttretens selbst endet, als noch nicht abgelaufen.
* § 3 Abs 1 Z 3 schließt die neue Fassung aus, wenn das Verlassenschaftsverfahren „schon früher eingeleitet hätte werden können“. Ob das zutrifft, ist eine Wertung (Eingabe von `neuAnzuwenden`), die das Modell nicht trifft.
* § 11 Z 2 Satz 2 sagt: Die Frist beginne „für das Kind frühestens mit 1. Juli 2004, sonst mit der Erlangung der Eigenberechtigung“. Gemeint sein kann (Lesart `nurFruehestens`), dass „sonst“ nur den Fall beschreibt, der weder Ehemann noch Kind ist, oder (Lesart `auchEigenberechtigung`), dass der Beginn für das Kind zusätzlich die Erlangung der Eigenberechtigung abwartet. Beide Lesarten werden gerechnet (`lesarten_beginn_kind_weichen_ab_gdw`); das Modell entscheidet nicht.
* § 11 Z 2 Satz 3 hemmt den Lauf der Frist, wenn jemand „innerhalb der letzten sechs Monate der Frist“ nicht eigenberechtigt war. Ob der Tag, der genau sechs Monate nach dem Beginn liegt, schon dazugehört, sagt der Wortlaut nicht; das Modell rechnet ihn dazu. Ebenso wenig sagt er, ob die Tage dazugehören, um die ein freier Endtag die Frist verlängert; ein Hindernis an diesen Tagen ist `offen` (`hemmung_freier_endtag`). Wie lange die Hemmung dauert, ergibt sich aus Tatsachen, die das Modell nicht kennt; ein Klagetag nach dem rechnerischen Fristende ist bei möglicher Hemmung `offen`, nicht „verspätet“.
* § 11 Eingangssatz sagt, die Z 1 bis 9 gälten „vom 1. Juli 2004 bis 31. Dezember 2004“. Ob das die Geltungsdauer der Sonderregeln (Anknüpfung etwa an den Tag der Handlung) oder nur den Zeitraum meint, in dem ein Anerkenntnis nach Z 7 abgegeben werden kann, sagt der Wortlaut nicht. Das Modell liest es für Z 7 als Obergrenze: Ein Anerkenntnis nach dem 31. Dezember 2004 wird von Z 7 nicht erfasst (`ehelich_durch_anerkenntnis_zeitraum`, `zeitraum_grenzen`); für die übrigen Z (1, 2, 4, 5, 8, 9) wendet das Modell den Zeitraum nicht an, weil sie an Fristen und Verfahren anknüpfen, die über den 31. Dezember 2004 hinauslaufen.
* § 11 Z 7 Satz 1 sagt „vor Ablauf von 300 Tagen nach Scheidung“; das Modell zählt den Tag nach der Scheidung als ersten Tag, die Geburt am 300. Tag danach ist noch rechtzeitig, die am Tag der Scheidung selbst ist nicht „nach“ ihr.

## Befunde

* **Erbrecht (§ 3, `erbrecht2005_grenzen`, `verlassenschaft_fruehere_einleitung`, `neuAnzuwenden_beispiele`):** Je nach Anknüpfung (Errichtung der Verfügung, Tod des Erblassers, erstmals anhängig gemachtes Verfahren, Anhängigwerden der Sache) gilt die neue Fassung ab dem 1. Jänner 2005, sonst das bisherige Recht; beim Verlassenschaftsverfahren nur, wenn es nicht schon früher hätte eingeleitet werden können.
* **Bestehende Abstammungsverhältnisse und Fristen (§§ 4, 5; `abstammungsverhaeltnis_grenze`, `frist_neues_recht_grenze`, `fristbeginn_fruehestens_inkraft`):** Bestehende Verhältnisse bleiben unberührt; noch nicht abgelaufene Fristen laufen nach neuem Recht; Fristen für bisher nicht bestehende Ansprüche beginnen frühestens am 1. Jänner 2005.
* **Widerspruch, Anerkenntnis, Verfahren (§§ 6, 7, Z 9; `widerspruch2005_grenzen`, `widerspruch2005_inkrafttretenstag_luecke`, `anerkenntnis2005_grenze`, `abstammungsverfahren2005_grenzen`, `verfahren2004_ausnahmen`):** Der Stichtag trennt bisheriges und neues Recht; am Tag des Inkrafttretens bleibt § 6 Abs 1 offen.
* **Bestreitung der Ehelichkeit 2004 (§ 11 Z 1 bis 6; `fristbeginn_ehemann`, `fristbeginn_fruehestens_juli2004`, `lesarten_beginn_kind_weichen_ab_gdw`, `fristende_jahr`, `rechtzeitig_bis_ende`, `rechtzeitig_freie_tage`, `hemmung_nur_letzte_sechs_monate`, `hemmung_freier_endtag`, `bestreitung_zurueckgenommen_wirkt_nicht`, `bestreitung_abstammung_feststeht_wirkt_nicht`):** Eine Jahresfrist ab Kenntnis (Ehemann: nicht vor der Geburt; Kind: nicht vor dem 1. Juli 2004); eine Rücknahme der Klage oder eine feststehende Abstammung von einem anderen Mann schließen die Bestreitung aus; eine Hemmung gibt es nur in den letzten sechs Monaten; rückt das Ende von einem freien Tag weiter, ist ein Hindernis an den hinzugekommenen Tagen `offen`.
* **Ehelichkeit, Staatsanwalt, Stattgabe (§ 11 Z 7 bis 9; `ehelich_durch_anerkenntnis_grenzen`, `staatsanwalt_nach_juni2004`, `stattgabe_nur_ehemann_staatsanwalt`):** Ein innerhalb von 300 Tagen nach der Scheidung geborenes Kind wird durch das Anerkenntnis des früheren Ehemanns ab 1. Juli 2004 ehelich; neue Beteiligungen des Staatsanwalts sind ab diesem Tag nicht mehr zulässig; Klagen des Ehemanns und des Staatsanwalts ist stattzugeben, wenn feststeht, dass das Kind nicht vom Ehemann abstammt (vorbehaltlich § 156a ABGB).

**Annahmen:** Alle Tage (Errichtung, Tod, Anhängigkeit, Einlangen, Kenntnis, Geburt, Scheidung, Anerkenntnis) und die Tatsachen (Hemmungsgrund, Abstammung feststeht, Klage zurückgenommen) sind Eingaben ohne Voreinstellung. Die Rechnung mit „Jahresfrist“ ist `plusJahre` (rechnerisches Ende am Tag gleicher Benennung, § 902 Abs 2 ABGB). Für die Klage nach § 11 Z 1 rückt dieses Ende an einem Samstag, Sonntag oder Feiertag nach § 903 Satz 3 ABGB und Art 5 EuFrÜb auf den nächsten Werktag, am Karfreitag ist das offen; eine Entscheidung gerade zu dieser Frist fand sich nicht (Suche 22. 12. 2026, Justiz, Volltext), es ist eine Folgerung aus der Regel für alle materiellen Fristen (`Grundlagen.Fristende`). Wo ein Ergebnis `Wertung` ist, bedeutet `ja`, dass die genannte Rechtsfolge eintritt, und `nein`, dass die Bestimmung sie nicht anordnet (nicht: das Gegenteil).

## Nicht modelliert

* @nicht-modelliert art4p9/t1: Begriffsbestimmung (Verweisung auf § 138 Abs 1 Z 2 und 3 und § 138a Abs 1 statt auf § 163b), keine Rechtsfolge mit Zeitbezug; nur zitiert.
* @nicht-modelliert art4p10/t1: Begriffsbestimmung („Erbserklärung“ ist ab 1. Jänner 2005 die Erbantrittserklärung): ein Datum und eine Verweisung; nur zitiert.
* @nicht-modelliert art4p11/z3: Die Klage kann auch von oder gegen Rechtsnachfolger erhoben werden: Parteirolle ohne Rechenregel; nur zitiert.
* @nicht-modelliert art4p11/z7/satz2-3: Verweisungen auf §§ 161 Abs 2 und 3, 162a bis 162d, 166, 177 und 177a Abs 2 ABGB; nur zitiert, die Inhalte stehen in den Modulen zu diesen Paragraphen.
* Die Dauer der Hemmung; die Inhalte der Fassungen (Abstammungsrecht, Erbrecht, Testamentsrecht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsvorschriften zum Kindschaftsrechts-Änderungsgesetz im Abstammungsrecht 2004/2005 (BGBl. I Nr. 58/2004 Art. 4 §§ 3 bis 11; Fristen, Widerspruch, Anerkenntnis, Verfahren) | `erbrecht2005_grenzen`, `verlassenschaft_fruehere_einleitung`, `neuAnzuwenden_beispiele`, `abstammungsverhaeltnis_grenze`, `frist_neues_recht_grenze`, `fristbeginn_fruehestens_inkraft`

namespace AustrianLawLean.ABGB.UebergangAbstammung2005

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist inFristVerschiebungOffen)
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung nach vor)

/-- Der letzte Tag der alten Rechtslage: der 31. Dezember 2004 („nach dem 31. Dezember 2004“, § 3 Abs 1; „zum Ablauf des 31. Dezember 2004“, § 7). -/
def letzterTag2004 : Datum := ⟨2004, 12, 31⟩

/-- Der erste Tag der neuen Rechtslage: der 1. Jänner 2005 („ab 1. Jänner 2005“, § 10). -/
def inkraft2005 : Datum := ⟨2005, 1, 1⟩

/-- Der erste Tag der Sonderregeln in § 11: der 1. Juli 2004. -/
def beginn2004 : Datum := ⟨2004, 7, 1⟩

/-- Der letzte Tag vor den Sonderregeln des § 11 Z 8 und Z 9: der 30. Juni 2004. -/
def letzterTagJuni2004 : Datum := ⟨2004, 6, 30⟩

/-- Das spätere von zwei Tagen. -/
def spaeter (a b : Datum) : Datum := if Datum.lt a b then b else a

/-- Ein Verfahren ist „zum Ablauf“ des genannten letzten Tages noch anhängig: Es wurde spätestens an diesem Tag anhängig gemacht und
    endete (`beendet`) nicht an diesem oder einem früheren Tag; `none`: es läuft noch. -/
def anhaengigZumAblauf (letzterTag anhaengigGemacht : Datum) (beendet : Option Datum) : Bool :=
  Datum.le anhaengigGemacht letzterTag &&
    (match beendet with
     | none => true
     | some e => nach letzterTag e)

/-! ## § 3: Erbrecht -/

/-- Die vier Gruppen von § 3 Abs 1 und ihre Anknüpfung. -/
inductive Gruppe where
  /-- Z 1: Art. I Z 27 bis 33 und 36; Anknüpfung: Errichtung der letztwilligen Verfügung. -/
  | letztwilligeVerfuegung
  /-- Z 2: Art. I Z 34 und 35; Anknüpfung: Tod des Erblassers. -/
  | erbfall
  /-- Z 3: Art. I Z 38 und 39; Anknüpfung: erstmaliges Anhängigmachen des Verlassenschaftsverfahrens. -/
  | verlassenschaftsverfahren
  /-- Z 4: Art. I Z 40 und 41; Anknüpfung: Anhängigwerden der Sache. -/
  | anhaengigeSache
  deriving DecidableEq, Repr

/-- BGBl. I Nr. 58/2004 Art. 4 § 3:
    @key art4p3/abs1
    @key art4p3/abs2
    Ist die neue Fassung der Gruppe anzuwenden? `ja`: ja, wenn der Anknüpfungstag nach dem 31. Dezember 2004 liegt (bei Z 3 zusätzlich: wenn das Verfahren nicht schon früher hätte eingeleitet werden können, `fruehereEinleitungMoeglich` ist eine Wertung); `nein`: Abs 2 „Sonst sind in diesen Fällen die bisher geltenden Bestimmungen weiter anzuwenden“. -/
def neuAnzuwenden (g : Gruppe) (anknuepfung : Datum) (fruehereEinleitungMoeglich : Wertung) : Wertung :=
  match g with
  | .verlassenschaftsverfahren => und (ofBool (nach letzterTag2004 anknuepfung)) (nicht fruehereEinleitungMoeglich)
  | _ => ofBool (nach letzterTag2004 anknuepfung)

/-- **Befund (§ 3 Abs 1, Grenzen):** Für jede der drei Gruppen mit einfacher Anknüpfung gilt die neue Fassung am 1. Jänner 2005, am 31. Dezember 2004 gilt das bisherige Recht. -/
theorem erbrecht2005_grenzen (g : Gruppe) (h : g ≠ .verlassenschaftsverfahren) (w : Wertung) :
    neuAnzuwenden g ⟨2004, 12, 31⟩ w = nein ∧ neuAnzuwenden g ⟨2005, 1, 1⟩ w = ja := by
  cases g <;> simp_all [neuAnzuwenden, nach, letzterTag2004, Datum.lt, Wertung.ofBool]

/-- **Befund (§ 3 Abs 1 Z 3):** Beim Verlassenschaftsverfahren hängt die Anwendung der neuen Fassung nach dem Stichtag von der Wertung ab, ob es früher hätte eingeleitet werden können: `nein` heißt neue Fassung, `ja` bisheriges Recht, `offen` bleibt offen; vor dem Stichtag gilt das bisherige Recht, auch bei offener Wertung. -/
theorem verlassenschaft_fruehere_einleitung :
    neuAnzuwenden .verlassenschaftsverfahren ⟨2005, 1, 1⟩ nein = ja ∧
    neuAnzuwenden .verlassenschaftsverfahren ⟨2005, 1, 1⟩ ja = nein ∧
    neuAnzuwenden .verlassenschaftsverfahren ⟨2005, 1, 1⟩ offen = offen ∧
    neuAnzuwenden .verlassenschaftsverfahren ⟨2004, 12, 31⟩ offen = nein := by
  decide

/-- Nicht-Leerheit: Jede Gruppe erreicht `ja` und `nein`; beim Verlassenschaftsverfahren auch `offen`. -/
theorem neuAnzuwenden_beispiele :
    neuAnzuwenden .letztwilligeVerfuegung ⟨2005, 3, 1⟩ offen = ja ∧ neuAnzuwenden .letztwilligeVerfuegung ⟨2003, 3, 1⟩ offen = nein ∧
    neuAnzuwenden .erbfall ⟨2005, 3, 1⟩ offen = ja ∧ neuAnzuwenden .erbfall ⟨2003, 3, 1⟩ offen = nein ∧
    neuAnzuwenden .anhaengigeSache ⟨2005, 3, 1⟩ offen = ja ∧ neuAnzuwenden .anhaengigeSache ⟨2003, 3, 1⟩ offen = nein ∧
    neuAnzuwenden .verlassenschaftsverfahren ⟨2005, 3, 1⟩ nein = ja ∧ neuAnzuwenden .verlassenschaftsverfahren ⟨2005, 3, 1⟩ ja = nein ∧
    neuAnzuwenden .verlassenschaftsverfahren ⟨2005, 3, 1⟩ offen = offen := by
  decide

/-! ## §§ 4 bis 7: bestehende Verhältnisse, Fristen, Widerspruch, Verfahren -/

/-- BGBl. I Nr. 58/2004 Art. 4 § 4:
    @key art4p4/t1
    Vor dem Inkrafttreten bestehende Abstammungsverhältnisse bleiben durch das bloße Inkrafttreten unberührt (`.bleibtUnberuehrt`); für später begründete sagt § 4 nichts (`.ungeregelt`). -/
def abstammungsverhaeltnis (bestehtSeit : Datum) : Anwendung :=
  if vor bestehtSeit inkraft2005 then .bleibtUnberuehrt else .ungeregelt

/-- BGBl. I Nr. 58/2004 Art. 4 § 5 Abs 1:
    @key art4p5/abs1
    Auf abstammungsrechtliche Fristen, die am Tag des Inkrafttretens noch nicht abgelaufen waren (der letzte Tag der Frist liegt nicht vor dem 1. Jänner 2005), sind die neuen Bestimmungen anzuwenden (`.neu`); für früher abgelaufene sagt Abs 1 nichts (`.ungeregelt`). -/
def fristNeuesRecht (letzterTagDerFrist : Datum) : Anwendung :=
  if Datum.le inkraft2005 letzterTagDerFrist then .neu else .ungeregelt

/-- BGBl. I Nr. 58/2004 Art. 4 § 5 Abs 2:
    @key art4p5/abs2
    Fristen für Ansprüche, die vor dem Inkrafttreten nicht bestanden haben, beginnen frühestens mit dem Inkrafttreten zu laufen: `some` das spätere von Beginn nach neuem Recht und 1. Jänner 2005. Für Ansprüche, die schon bestanden, sagt Abs 2 nichts (`none`). -/
def fristbeginnNeuerAnspruch (anspruchBestandVorher : Bool) (beginnNachNeuemRecht : Datum) : Option Datum :=
  if anspruchBestandVorher then none else some (spaeter beginnNachNeuemRecht inkraft2005)

/-- BGBl. I Nr. 58/2004 Art. 4 § 6 Abs 1:
    @key art4p6/abs1
    Widerspruch gegen ein Anerkenntnis: Ist er vor dem Inkrafttreten bei Gericht eingelangt, sind die Wirkungen nach den bisherigen Bestimmungen zu beurteilen (`.bisherig`); ist er nach dem Inkrafttreten eingelangt, gilt die neue Fassung (`.neu`). Für den Tag des Inkrafttretens selbst sagt Abs 1 nichts (`.ungeregelt`). -/
def widerspruch2005 (eingelangt : Datum) : Anwendung :=
  if vor eingelangt inkraft2005 then .bisherig
  else if nach inkraft2005 eingelangt then .neu
  else .ungeregelt

/-- BGBl. I Nr. 58/2004 Art. 4 § 6 Abs 2:
    @key art4p6/abs2
    Die Wirksamkeit eines Anerkenntnisses nach § 163e ABGB ist nach der neuen Fassung zu beurteilen (`.neu`), wenn die Urkunde dem Standesbeamten zum Zeitpunkt des Inkrafttretens noch nicht zugekommen ist (Annahme: Zugang am Tag des Inkrafttretens selbst gehört dazu); sonst sagt Abs 2 nichts (`.ungeregelt`). -/
def anerkenntnis2005 (zugekommen : Datum) : Anwendung :=
  if Datum.le inkraft2005 zugekommen then .neu else .ungeregelt

/-- BGBl. I Nr. 58/2004 Art. 4 § 7:
    @key art4p7/t1/satz1-2
    In gerichtlichen Abstammungsverfahren, die zum Ablauf des 31. Dezember 2004 noch anhängig sind, sind die bisher geltenden Bestimmungen weiter anzuwenden (Satz 1), ebenso für die Wirkung der Entscheidung in diesen Verfahren (Satz 2). Für andere Verfahren sagt § 7 nichts. -/
def abstammungsverfahren2005 (anhaengigGemacht : Datum) (beendet : Option Datum) : Anwendung :=
  if anhaengigZumAblauf letzterTag2004 anhaengigGemacht beendet then .bisherig else .ungeregelt

/-- **Befund (§ 4, Grenze):** Ein Verhältnis, das seit dem 31. Dezember 2004 besteht, bleibt unberührt, eines seit dem 1. Jänner 2005 nicht ausdrücklich. -/
theorem abstammungsverhaeltnis_grenze :
    abstammungsverhaeltnis ⟨2004, 12, 31⟩ = .bleibtUnberuehrt ∧ abstammungsverhaeltnis ⟨2005, 1, 1⟩ = .ungeregelt := by
  decide

/-- **Befund (§ 5 Abs 1, Grenze):** Eine Frist, die am 1. Jänner 2005 endet, war am Tag des Inkrafttretens noch nicht abgelaufen; eine, die am 31. Dezember 2004 endete, schon. -/
theorem frist_neues_recht_grenze :
    fristNeuesRecht ⟨2005, 1, 1⟩ = .neu ∧ fristNeuesRecht ⟨2004, 12, 31⟩ = .ungeregelt := by
  decide

/-- **Befund (§ 5 Abs 2):** Der Beginn der Frist für einen bisher nicht bestehenden Anspruch liegt nie vor dem Inkrafttreten; liegt der Beginn nach neuem Recht später, bleibt er; für bestehende Ansprüche sagt Abs 2 nichts. -/
theorem fristbeginn_fruehestens_inkraft :
    fristbeginnNeuerAnspruch false ⟨2004, 3, 1⟩ = some inkraft2005 ∧
    fristbeginnNeuerAnspruch false ⟨2005, 1, 1⟩ = some inkraft2005 ∧
    fristbeginnNeuerAnspruch false ⟨2005, 6, 1⟩ = some ⟨2005, 6, 1⟩ ∧
    fristbeginnNeuerAnspruch true ⟨2004, 3, 1⟩ = none := by
  decide

/-- **Befund (§ 6 Abs 1, Grenzen):** Ein Widerspruch am 31. Dezember 2004 fällt unter das bisherige Recht, einer am 2. Jänner 2005 unter das neue. -/
theorem widerspruch2005_grenzen :
    widerspruch2005 ⟨2004, 12, 31⟩ = .bisherig ∧ widerspruch2005 ⟨2005, 1, 2⟩ = .neu := by
  decide

/-- **Befund (§ 6 Abs 1, Lücke am Tag des Inkrafttretens):** Der Wortlaut „vor“ und „nach“ lässt den Tag des Inkrafttretens selbst aus: ein Widerspruch am 1. Jänner 2005 ist `.ungeregelt`. -/
theorem widerspruch2005_inkrafttretenstag_luecke : widerspruch2005 inkraft2005 = .ungeregelt := by
  decide

/-- **Befund (§ 6 Abs 2, Grenze):** Eine Urkunde, die am 31. Dezember 2004 zugeht, bekommt das neue Recht nicht ausdrücklich; eine vom 1. Jänner 2005 an schon. -/
theorem anerkenntnis2005_grenze :
    anerkenntnis2005 ⟨2004, 12, 31⟩ = .ungeregelt ∧ anerkenntnis2005 ⟨2005, 1, 1⟩ = .neu := by
  decide

/-- **Befund (§ 7, Grenzen):** Anhängig gemacht am 31. Dezember 2004 und noch nicht beendet: bisheriges Recht; am selben Tag beendet: nicht mehr anhängig zum Ablauf (`.ungeregelt`); am 1. Jänner 2005 anhängig gemacht: nicht erfasst. -/
theorem abstammungsverfahren2005_grenzen :
    abstammungsverfahren2005 ⟨2004, 12, 31⟩ none = .bisherig ∧
    abstammungsverfahren2005 ⟨2004, 6, 1⟩ (some ⟨2005, 1, 1⟩) = .bisherig ∧
    abstammungsverfahren2005 ⟨2004, 6, 1⟩ (some ⟨2004, 12, 31⟩) = .ungeregelt ∧
    abstammungsverfahren2005 ⟨2005, 1, 1⟩ none = .ungeregelt := by
  decide

/-! ## § 11: Bestreitung der Ehelichkeit vom 1. Juli bis 31. Dezember 2004 -/

/-- BGBl. I Nr. 58/2004 Art. 4 § 11 Satz 1:
    @key art4p11/t1/satz1
    Die Sonderregeln der Z 1 bis 9 gelten vom 1. Juli 2004 bis 31. Dezember 2004 (beide Tage eingeschlossen). -/
def imZeitraum (tag : Datum) : Bool := Datum.le beginn2004 tag && Datum.le tag letzterTag2004

/-- Wer die Ehelichkeit bestreiten kann (Z 1). -/
inductive Berechtigter where
  | kind
  | ehemann
  deriving DecidableEq, Repr

/-- Lesarten von Z 2 Satz 2 für das Kind (siehe Spannungen). -/
inductive LesartKind where
  /-- „frühestens mit 1. Juli 2004“, das „sonst“ meint einen anderen Fall. -/
  | nurFruehestens
  /-- Für das Kind beginnt die Frist zusätzlich nicht vor der Erlangung der Eigenberechtigung. -/
  | auchEigenberechtigung
  deriving DecidableEq, Repr

/-- BGBl. I Nr. 58/2004 Art. 4 § 11 Z 2 Satz 1 und 2:
    @key art4p11/z2/satz1-2
    Die Frist beginnt mit der Kenntnis von Umständen, die für die Abstammung von einem anderen Mann sprechen; für den Ehemann frühestens mit der Geburt des Kindes, für das Kind frühestens mit 1. Juli 2004 (nach der zweiten Lesart auch nicht vor der Erlangung der Eigenberechtigung). -/
def fristbeginn (l : LesartKind) (b : Berechtigter) (kenntnis geburt eigenberechtigt : Datum) : Datum :=
  match b with
  | .ehemann => spaeter kenntnis geburt
  | .kind =>
    match l with
    | .nurFruehestens => spaeter kenntnis beginn2004
    | .auchEigenberechtigung => spaeter (spaeter kenntnis beginn2004) eigenberechtigt

/-- BGBl. I Nr. 58/2004 Art. 4 § 11 Z 1:
    @key art4p11/z1
    Rechnerisches Ende der Frist: ein Jahr nach dem Beginn (`plusJahre`, wie § 902 Abs 2 ABGB), noch ohne Verschiebung auf einen Werktag und ohne Hemmung (dazu `rechtzeitig`). -/
def fristende (beginn : Datum) : Datum := Datum.plusJahre beginn 1

/-- BGBl. I Nr. 58/2004 Art. 4 § 11 Z 2 Satz 3:
    @key art4p11/z2/satz3
    Liegt der Tag in den letzten sechs Monaten der Frist? `ja` ab dem Tag sechs Monate nach dem Beginn bis zum rechnerischen Fristende. Rückt das Ende von einem freien Tag auf den nächsten Werktag, sind die Tage dazwischen und dieser Werktag `offen`: Ob sie noch zu den letzten sechs Monaten der Frist gehören, sagt der Wortlaut nicht. Der Anfang der sechs Monate bleibt am rechnerischen Tag (Lesart). -/
def inLetztenSechsMonaten (k : Fristkalender) (beginn tag : Datum) : Wertung :=
  if Datum.lt tag (Datum.plusMonate beginn 6) then nein else inFristVerschiebungOffen k (fristende beginn) tag

/-- BGBl. I Nr. 58/2004 Art. 4 § 11 Z 2 Satz 3:
    @key art4p11/z2/satz3
    Der Lauf der Frist ist an diesem Tag gehemmt, wenn der Tag in den letzten sechs Monaten liegt und der Berechtigte nicht eigenberechtigt war oder durch ein unvorhergesehenes oder unabwendbares Ereignis an der Bestreitung gehindert ist (`gehindert` ist eine Wertung). An den Tagen, um die ein freier Endtag die Frist verschiebt, ist ein solches Hindernis `offen`. -/
def gehemmtAm (k : Fristkalender) (beginn tag : Datum) (nichtEigenberechtigt : Bool) (gehindert : Wertung) : Wertung :=
  und (inLetztenSechsMonaten k beginn tag) (oder (ofBool nichtEigenberechtigt) gehindert)

/-- BGBl. I Nr. 58/2004 Art. 4 § 11 Z 1:
    @key art4p11/z1
    Klage am `klage` (Tag, an dem sie bei Gericht einlangt): `ja` innerhalb der Jahresfrist; fällt das rechnerische Ende auf einen Samstag, Sonntag oder Feiertag, genügt der nächste Werktag, am Karfreitag ist das `offen` (Folgerung, `Grundlagen.MaterielleFrist`); danach `nein`, wenn es keine Hemmung gab, sonst `offen`, weil die Hemmung die Frist verlängert und das Modell die Dauer nicht kennt (`hemmung`: gab es eine Hemmung?). -/
def rechtzeitig (k : Fristkalender) (beginn klage : Datum) (hemmung : Wertung) : Wertung :=
  match inFrist k (fristende beginn) klage, hemmung with
  | ja, _ => ja
  | offen, _ => offen
  | nein, nein => nein
  | nein, _ => offen

/-- BGBl. I Nr. 58/2004 Art. 4 § 11 Z 1, 4 und 5:
    @key art4p11/z4
    @key art4p11/z5
    Wirkt die Bestreitung nach den Sonderregeln? Nicht, wenn die Klage zurückgenommen wurde (Z 5: als nicht erfolgt anzusehen) und nicht, solange die Abstammung von einem anderen Mann feststeht (Z 4: nicht zulässig); sonst hängt es von der Rechtzeitigkeit der Klage ab. `nein` heißt hier: Die Bestimmung lässt die Bestreitung nicht wirken. -/
def bestreitungWirkt (k : Fristkalender) (beginn klage : Datum) (hemmung : Wertung) (abstammungFeststeht klageZurueckgenommen : Bool) : Wertung :=
  if klageZurueckgenommen then nein
  else if abstammungFeststeht then nein
  else rechtzeitig k beginn klage hemmung

/-- **Befund (Z 2 Satz 1 und 2, Ehemann):** Der Beginn der Frist ist für den Ehemann nie vor der Geburt und nie vor der Kenntnis. -/
theorem fristbeginn_ehemann :
    fristbeginn .nurFruehestens .ehemann ⟨2004, 9, 1⟩ ⟨2004, 3, 1⟩ ⟨2020, 1, 1⟩ = ⟨2004, 9, 1⟩ ∧
    fristbeginn .nurFruehestens .ehemann ⟨2003, 9, 1⟩ ⟨2004, 3, 1⟩ ⟨2020, 1, 1⟩ = ⟨2004, 3, 1⟩ := by
  decide

/-- **Befund (Z 2 Satz 2, Kind, frühestens 1. Juli 2004):** Für das Kind beginnt die Frist bei Kenntnis vor dem 1. Juli 2004 am 1. Juli 2004, bei späterer Kenntnis mit ihr (in beiden Lesarten, solange die Eigenberechtigung nicht später liegt). -/
theorem fristbeginn_fruehestens_juli2004 (l : LesartKind) :
    fristbeginn l .kind ⟨2003, 5, 5⟩ ⟨2003, 1, 1⟩ ⟨2004, 1, 1⟩ = beginn2004 ∧
    fristbeginn l .kind ⟨2004, 7, 1⟩ ⟨2003, 1, 1⟩ ⟨2004, 1, 1⟩ = beginn2004 ∧
    fristbeginn l .kind ⟨2004, 7, 2⟩ ⟨2003, 1, 1⟩ ⟨2004, 1, 1⟩ = ⟨2004, 7, 2⟩ := by
  cases l <;> decide

/-- **Satz (Lesarten, Kind):** Die beiden Lesarten ergeben denselben Beginn genau dann, wenn die Eigenberechtigung nicht nach dem Beginn nach der ersten Lesart liegt. -/
theorem lesarten_beginn_kind_weichen_ab_gdw (kenntnis geburt eig : Datum) :
    fristbeginn .nurFruehestens .kind kenntnis geburt eig ≠ fristbeginn .auchEigenberechtigung .kind kenntnis geburt eig ↔
      Datum.lt (spaeter kenntnis beginn2004) eig = true := by
  simp only [fristbeginn]
  generalize spaeter kenntnis beginn2004 = x
  simp only [spaeter]
  by_cases h : Datum.lt x eig = true
  · simp only [h, ite_true]
    constructor
    · intro _; trivial
    · intro _ heq
      rw [← heq] at h
      simp [Datum.lt] at h
  · simp [h]

/-- **Befund (Z 1, Jahresfrist):** Beginn 15. September 2004: rechnerisches Ende am 15. September 2005; Beginn 29. Februar 2004: am 28. Februar 2005 (Klemmregel). -/
theorem fristende_jahr :
    fristende ⟨2004, 9, 15⟩ = ⟨2005, 9, 15⟩ ∧ fristende ⟨2004, 2, 29⟩ = ⟨2005, 2, 28⟩ := by
  decide

/-- **Befund (Z 1, Grenzen):** Die Klage am rechnerischen Fristende ist rechtzeitig, am Tag danach nur ohne Hemmung verspätet (`nein`); bei Hemmung oder offener Frage bleibt es offen. -/
theorem rechtzeitig_bis_ende :
    rechtzeitig (argKalender .offen) ⟨2004, 9, 15⟩ ⟨2005, 9, 15⟩ nein = ja ∧
    rechtzeitig (argKalender .offen) ⟨2004, 9, 15⟩ ⟨2005, 9, 16⟩ nein = nein ∧
    rechtzeitig (argKalender .offen) ⟨2004, 9, 15⟩ ⟨2005, 9, 16⟩ ja = offen ∧
    rechtzeitig (argKalender .offen) ⟨2004, 9, 15⟩ ⟨2005, 9, 16⟩ offen = offen := by
  decide +kernel

/-- **Befund (Z 1, freier Endtag):** Beginn 18. September 2004, Ende am Sonntag, 18. September 2005: Die Klage am Montag ist rechtzeitig, am Dienstag nicht. Beginn 14. April 2005, Ende am Karfreitag, 14. April 2006: am Dienstag nach Ostern offen, am Mittwoch verspätet. -/
theorem rechtzeitig_freie_tage :
    rechtzeitig (argKalender .offen) ⟨2004, 9, 18⟩ ⟨2005, 9, 19⟩ nein = ja ∧
    rechtzeitig (argKalender .offen) ⟨2004, 9, 18⟩ ⟨2005, 9, 20⟩ nein = nein ∧
    rechtzeitig (argKalender .offen) ⟨2005, 4, 14⟩ ⟨2006, 4, 18⟩ nein = offen ∧
    rechtzeitig (argKalender .offen) ⟨2005, 4, 14⟩ ⟨2006, 4, 19⟩ nein = nein := by
  decide +kernel

/-- **Befund (Z 2 Satz 3):** Eine Hemmung gibt es nur in den letzten sechs Monaten: am Tag davor (beginn 15. September 2004, Tag 14. März 2005) nie, am Tag sechs Monate nach dem Beginn (15. März 2005) bei fehlender Eigenberechtigung ja, am rechnerischen Fristende ebenso, am Tag danach nicht mehr. -/
theorem hemmung_nur_letzte_sechs_monate (g : Wertung) :
    gehemmtAm (argKalender .offen) ⟨2004, 9, 15⟩ ⟨2005, 3, 14⟩ true g = nein ∧
    gehemmtAm (argKalender .offen) ⟨2004, 9, 15⟩ ⟨2005, 3, 15⟩ true g = ja ∧
    gehemmtAm (argKalender .offen) ⟨2004, 9, 15⟩ ⟨2005, 9, 15⟩ true g = ja ∧
    gehemmtAm (argKalender .offen) ⟨2004, 9, 15⟩ ⟨2005, 9, 16⟩ true g = nein := by
  cases g <;> decide +kernel

/-- **Befund (Z 2 Satz 3, freier Endtag):** Beginn 18. September 2004, rechnerisches Ende am Sonntag, 18. September 2005: Ein Hindernis am Sonntag hemmt; eines am Montag ist `offen`, die Klage am Dienstag darum ebenso; am Dienstag gibt es keine Hemmung mehr. Ohne Hindernis ist auch der Montag `nein`. -/
theorem hemmung_freier_endtag :
    gehemmtAm (argKalender .offen) ⟨2004, 9, 18⟩ ⟨2005, 9, 18⟩ false ja = ja ∧
    gehemmtAm (argKalender .offen) ⟨2004, 9, 18⟩ ⟨2005, 9, 19⟩ false ja = offen ∧
    gehemmtAm (argKalender .offen) ⟨2004, 9, 18⟩ ⟨2005, 9, 19⟩ false nein = nein ∧
    gehemmtAm (argKalender .offen) ⟨2004, 9, 18⟩ ⟨2005, 9, 20⟩ false ja = nein ∧
    rechtzeitig (argKalender .offen) ⟨2004, 9, 18⟩ ⟨2005, 9, 20⟩
      (gehemmtAm (argKalender .offen) ⟨2004, 9, 18⟩ ⟨2005, 9, 19⟩ false ja) = offen := by
  decide +kernel

/-- **Befund (Z 5):** Eine zurückgenommene Klage lässt die Bestreitung nicht wirken, wie rechtzeitig sie auch war. -/
theorem bestreitung_zurueckgenommen_wirkt_nicht (kal : Fristkalender) (b k : Datum) (h : Wertung) (f : Bool) :
    bestreitungWirkt kal b k h f true = nein := by
  simp [bestreitungWirkt]

/-- **Befund (Z 4):** Solange die Abstammung von einem anderen Mann feststeht, wirkt die Bestreitung nicht. -/
theorem bestreitung_abstammung_feststeht_wirkt_nicht (kal : Fristkalender) (b k : Datum) (h : Wertung) :
    bestreitungWirkt kal b k h true false = nein := by
  simp [bestreitungWirkt]

/-- Nicht-Leerheit: rechtzeitig, wirksam (`ja`); verspätet ohne Hemmung (`nein`); verspätet bei Hemmung (`offen`). -/
theorem bestreitung_beispiele :
    bestreitungWirkt (argKalender .offen) ⟨2004, 9, 15⟩ ⟨2005, 1, 10⟩ nein false false = ja ∧
    bestreitungWirkt (argKalender .offen) ⟨2004, 9, 15⟩ ⟨2006, 1, 10⟩ nein false false = nein ∧
    bestreitungWirkt (argKalender .offen) ⟨2004, 9, 15⟩ ⟨2006, 1, 10⟩ ja false false = offen := by
  decide +kernel

/-! ## § 11 Z 6 bis 9: Genehmigung, Ehelichkeit, Staatsanwalt, anhängige Verfahren -/

/-- BGBl. I Nr. 58/2004 Art. 4 § 11 Z 6:
    @key art4p11/z6
    Der Jugendwohlfahrtsträger bedarf zu Klagen in Abstammungsangelegenheiten nicht der Genehmigung des Gerichtes (`some false`: Genehmigung nicht nötig); für andere Kläger sagt Z 6 nichts (`none`). -/
def genehmigungNoetig (jugendwohlfahrtstraeger : Bool) : Option Bool :=
  if jugendwohlfahrtstraeger then some false else none

/-- BGBl. I Nr. 58/2004 Art. 4 § 11 Z 7 Satz 1:
    @key art4p11/z7/satz1
    Ein Kind, das vor Ablauf von 300 Tagen nach der Scheidung geboren wird, wird ehelich (`some true`), wenn der frühere Ehemann der Mutter ab dem 1. Juli 2004 die Vaterschaft anerkennt; sonst sagt Satz 1 nichts (`none`). Gezählt wird ab dem Tag nach der Scheidung. Nach dem Eingangssatz von § 11 (`imZeitraum`) gilt die Regel nur für ein Anerkenntnis vom 1. Juli bis 31. Dezember 2004; danach gibt das Modell `none` (Lesart, siehe die Spannungen im Kopf). -/
def ehelichDurchAnerkenntnis (scheidung geburt anerkenntnis : Datum) : Option Bool :=
  if nach scheidung geburt && Datum.le geburt (Datum.plusTage scheidung 300) && imZeitraum anerkenntnis
  then some true else none

/-- BGBl. I Nr. 58/2004 Art. 4 § 11 Z 8:
    @key art4p11/z8
    Ab dem 1. Juli 2004 (nach dem Außerkrafttreten von § 159 Abs 1 erster und dritter Satz und Abs 2 mit Ablauf des 30. Juni 2004) sind neue Beteiligungen des Staatsanwalts nicht mehr zulässig (`some false`); für frühere Beteiligungen sagt Z 8 nichts (`none`). Das Außerkrafttreten selbst ist nur zitiert. -/
def staatsanwaltBeteiligungZulaessig (neueBeteiligungAm : Datum) : Option Bool :=
  if nach letzterTagJuni2004 neueBeteiligungAm then some false else none

/-- Die Vorschriften, die Z 9 Satz 1 vom Weiteranwenden des bisherigen Rechts ausnimmt: §§ 156, 157, 158 und § 159 Abs 1 zweiter Satz. -/
def ausgenommen2004 : List String := ["156", "157", "158", "159 Abs 1 Satz 2"]

/-- BGBl. I Nr. 58/2004 Art. 4 § 11 Z 9 Satz 1 und 2:
    @key art4p11/z9/satz1-2
    In gerichtlichen Abstammungsverfahren, die zum Ablauf des 30. Juni 2004 noch anhängig sind, gelten die bisherigen Bestimmungen weiter (`.bisherig`), mit Ausnahme der genannten Vorschriften (für sie sagt Z 9 nichts: `.ungeregelt`); ebenso für die Wirkung der Entscheidung. -/
def verfahren2004 (paragraph : String) (anhaengigGemacht : Datum) (beendet : Option Datum) : Anwendung :=
  if anhaengigZumAblauf letzterTagJuni2004 anhaengigGemacht beendet then
    (if paragraph ∈ ausgenommen2004 then .ungeregelt else .bisherig)
  else .ungeregelt

/-- Wer klagt oder beantragt (Z 9 Satz 3). -/
inductive Klaeger where
  | ehemann
  | staatsanwalt
  | kind
  deriving DecidableEq, Repr

/-- BGBl. I Nr. 58/2004 Art. 4 § 11 Z 9 Satz 3:
    @key art4p11/z9/satz3
    Klagen des Ehemanns und Klagen oder Anträgen des Staatsanwalts ist stattzugeben, wenn feststeht, dass das Kind nicht vom Ehemann abstammt, vorbehaltlich des § 156a ABGB (`vorbehalt156aGreift` ist eine Wertung). `ja`: die Stattgabe ist angeordnet; `nein`: Satz 3 ordnet sie nicht an (kein „abzuweisen“). -/
def stattgabeAngeordnet (k : Klaeger) (feststehtNichtVomEhemann : Bool) (vorbehalt156aGreift : Wertung) : Wertung :=
  match k with
  | .kind => nein
  | _ => und (ofBool feststehtNichtVomEhemann) (nicht vorbehalt156aGreift)

/-- **Befund (Z 6):** Nur für den Jugendwohlfahrtsträger ist die Genehmigung ausdrücklich nicht nötig, für andere sagt Z 6 nichts. -/
theorem genehmigung_nur_jugendwohlfahrt :
    genehmigungNoetig true = some false ∧ genehmigungNoetig false = none := by
  decide

/-- **Befund (Z 7 Satz 1, Grenzen):** Scheidung am 1. Juli 2004: Geburt am 300. Tag danach (27. April 2005) und Anerkenntnis am 1. Juli 2004 genügen; Geburt am 301. Tag, am Tag der Scheidung oder ein Anerkenntnis am 30. Juni 2004 genügen nicht. -/
theorem ehelich_durch_anerkenntnis_grenzen :
    ehelichDurchAnerkenntnis ⟨2004, 7, 1⟩ ⟨2005, 4, 27⟩ ⟨2004, 7, 1⟩ = some true ∧
    ehelichDurchAnerkenntnis ⟨2004, 7, 1⟩ ⟨2005, 4, 28⟩ ⟨2004, 7, 1⟩ = none ∧
    ehelichDurchAnerkenntnis ⟨2004, 7, 1⟩ ⟨2004, 7, 1⟩ ⟨2004, 7, 1⟩ = none ∧
    ehelichDurchAnerkenntnis ⟨2004, 7, 1⟩ ⟨2004, 7, 2⟩ ⟨2004, 6, 30⟩ = none := by
  decide

/-- **Befund (§ 11 Eingangssatz, Geltungszeitraum bei Z 7):** Ein Anerkenntnis am letzten Tag des Zeitraums (31. Dezember 2004) wirkt noch, eines am 1. Jänner 2005 und eines im Jahr 2010 nicht mehr (Lesart: der Eingangssatz begrenzt die Geltung der Z 7 nach oben). -/
theorem ehelich_durch_anerkenntnis_zeitraum :
    ehelichDurchAnerkenntnis ⟨2004, 7, 1⟩ ⟨2005, 4, 27⟩ ⟨2004, 12, 31⟩ = some true ∧
    ehelichDurchAnerkenntnis ⟨2004, 7, 1⟩ ⟨2005, 4, 27⟩ ⟨2005, 1, 1⟩ = none ∧
    ehelichDurchAnerkenntnis ⟨2004, 7, 1⟩ ⟨2005, 4, 27⟩ ⟨2010, 7, 1⟩ = none := by
  decide

/-- **Befund (Z 2 Satz 3 und Z 1, Verbindung):** Ist die Hemmung nach Z 2 Satz 3 festgestellt oder offen (`gehemmtAm … ≠ nein`) und die Klage nach dem rechnerischen Fristende erhoben, ist sie nicht `nein`, sondern `offen` (die Hemmung verlängert die Frist, das Modell kennt die Dauer nicht). -/
theorem gehemmt_macht_nicht_verspaetet (k : Fristkalender) (beginn tag klage : Datum) (n : Bool) (g : Wertung)
    (h : gehemmtAm k beginn tag n g ≠ nein) : rechtzeitig k beginn klage (gehemmtAm k beginn tag n g) ≠ nein := by
  revert h; generalize gehemmtAm k beginn tag n g = w
  unfold rechtzeitig; cases inFrist k (fristende beginn) klage <;> cases w <;> simp

/-- **Befund (Z 8, Grenze):** Eine neue Beteiligung des Staatsanwalts am 30. Juni 2004 ist von Z 8 nicht erfasst, am 1. Juli 2004 nicht mehr zulässig. -/
theorem staatsanwalt_nach_juni2004 :
    staatsanwaltBeteiligungZulaessig ⟨2004, 6, 30⟩ = none ∧ staatsanwaltBeteiligungZulaessig ⟨2004, 7, 1⟩ = some false := by
  decide

/-- **Befund (Z 9 Satz 1 und 2, Ausnahmen und Grenze):** Ein am 30. Juni 2004 anhängiges Verfahren behält das bisherige Recht, außer für die §§ 156, 157, 158 und § 159 Abs 1 zweiter Satz; ein am selben Tag beendetes nicht. -/
theorem verfahren2004_ausnahmen :
    verfahren2004 "160" ⟨2004, 1, 1⟩ none = .bisherig ∧ verfahren2004 "156" ⟨2004, 1, 1⟩ none = .ungeregelt ∧
    verfahren2004 "157" ⟨2004, 1, 1⟩ none = .ungeregelt ∧ verfahren2004 "158" ⟨2004, 1, 1⟩ none = .ungeregelt ∧
    verfahren2004 "159 Abs 1 Satz 2" ⟨2004, 1, 1⟩ none = .ungeregelt ∧
    verfahren2004 "160" ⟨2004, 1, 1⟩ (some ⟨2004, 6, 30⟩) = .ungeregelt ∧
    verfahren2004 "160" ⟨2004, 1, 1⟩ (some ⟨2004, 7, 1⟩) = .bisherig := by
  decide

/-- **Befund (Stichtage):** Die Stichtage dieses Moduls sind gültige Kalendertage. -/
theorem stichtage_gueltig :
    letzterTag2004.gueltig = true ∧ inkraft2005.gueltig = true ∧ beginn2004.gueltig = true ∧
    letzterTagJuni2004.gueltig = true := by
  decide

/-- **Befund (Z 9 Satz 3):** Die Stattgabe ist nur für Klagen des Ehemanns und des Staatsanwalts angeordnet, nicht für das Kind; sie verlangt, dass feststeht, dass das Kind nicht vom Ehemann abstammt, und hängt am Vorbehalt des § 156a. -/
theorem stattgabe_nur_ehemann_staatsanwalt :
    stattgabeAngeordnet .ehemann true nein = ja ∧ stattgabeAngeordnet .staatsanwalt true nein = ja ∧
    stattgabeAngeordnet .kind true nein = nein ∧ stattgabeAngeordnet .ehemann false nein = nein ∧
    stattgabeAngeordnet .ehemann true ja = nein ∧ stattgabeAngeordnet .ehemann true offen = offen := by
  decide

/-- **Befund (Z 2 Satz 1 und 2, Z 7 Satz 2; Zeitraum):** Der Zeitraum der Sonderregeln beginnt am 1. Juli 2004 und endet am 31. Dezember 2004, beide Tage eingeschlossen. -/
theorem zeitraum_grenzen :
    imZeitraum ⟨2004, 6, 30⟩ = false ∧ imZeitraum ⟨2004, 7, 1⟩ = true ∧
    imZeitraum ⟨2004, 12, 31⟩ = true ∧ imZeitraum ⟨2005, 1, 1⟩ = false := by
  decide

end AustrianLawLean.ABGB.UebergangAbstammung2005
