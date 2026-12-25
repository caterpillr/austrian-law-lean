import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Fristen
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020
import AustrianLawLean.AHG.Haftung

/-!
# Abänderungsantrag (§§ 72 bis 77 AußStrG)

Die Abänderung rechtskräftiger Sachbeschlüsse: Subsidiarität, Gründe, Fristen, Zuständigkeit und Entscheidung. **Ab wann:** nur, wenn das Datum der Entscheidung erster Instanz, deren Abänderung beantragt wird, nach dem 31. Dezember 2004 liegt (§ 203 Abs 8).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 72 (`NOR40046700`), § 73 (`NOR40046701`), § 74 (`NOR40046702`), § 75 (`NOR40046703`), § 76 (`NOR40046704`), § 77 (`NOR40046705`).

Ausschlüsse an anderer Stelle (dieselbe Fassung; nur der Ausschluss, die übrigen Sätze gehören zu späteren Paketen): § 90 (`NOR40192594`), § 107 (`NOR40254140`), § 111d (`NOR40194084`), § 139 (`NOR40192639`), § 180 (`NOR40046808`).

Zitate:
* **§ 72 AußStrG:**
  * § 72: „Können die Wirkungen eines Beschlusses nicht durch die Einleitung eines anderen gerichtlichen Verfahrens beseitigt werden, so kann dessen Abänderung nach den folgenden Bestimmungen begehrt werden.“
* **§ 73 AußStrG:**
  * § 73 Abs 1 Satz 1: „Nach dem Eintritt der Rechtskraft eines Beschlusses, mit dem über die Sache entschieden wurde, kann seine Abänderung beantragt werden, wenn“
  * § 73 Abs 1 Z 1: „die Partei in dem vorangegangenen Verfahren nicht vertreten war,“
  * § 73 Abs 1 Z 2: „die Partei eines gesetzlichen Vertreters bedarf und nicht durch einen solchen vertreten war und die Verfahrensführung nicht nachträglich genehmigt wurde,“
  * § 73 Abs 1 Z 3: „ein ausgeschlossener oder mit Erfolg abgelehnter Richter oder Rechtspfleger entschieden hat,“
  * § 73 Abs 1 Z 4: „die Voraussetzungen nach § 530 Abs. 1 Z 1 bis 5 ZPO vorliegen,“
  * § 73 Abs 1 Z 5: „eine Partei eine über die Sache früher ergangene, bereits rechtskräftige Entscheidung auffindet oder zu benützen in den Stand gesetzt wird, welche zwischen den Parteien des dem abzuändernden Beschluss zugrunde liegenden Verfahrens Recht schafft, oder“
  * § 73 Abs 1 Z 6: „die Partei in Kenntnis von neuen Tatsachen gelangt oder Beweismittel auffindet oder zu benützen in den Stand gesetzt wird, deren Vorbringen und Benützung im früheren Verfahren eine ihr günstigere Entscheidung herbeigeführt hätte.“
  * § 73 Abs 2: „Ein Abänderungsgrund nach Abs. 1 Z 1 bis 4 liegt nicht vor, wenn der Umstand, der dem Abänderungsantrag zu Grunde gelegt wird, bereits im vorangegangenen Verfahren hätte geltend gemacht werden können oder ohne Erfolg geltend gemacht wurde.“
  * § 73 Abs 3: „Ein Abänderungsgrund nach Abs. 1 Z 5 und 6 liegt nur dann vor, wenn die Partei ohne ihr Verschulden außerstande war, die Rechtskraft der Entscheidung oder die neuen Tatsachen oder Beweismittel in dem vorangegangenen Verfahren geltend zu machen.“
* **§ 74 AußStrG:**
  * § 74 Abs 1: „Der Abänderungsantrag ist binnen vier Wochen anzubringen.“
  * § 74 Abs 2 Satz 1: „Diese Frist ist von dem Tag zu berechnen, an welchem“
  * § 74 Abs 2 Z 1: „die Entscheidung der Partei wirksam zugestellt wurde (§ 73 Abs. 1 Z 1 und 2),“
  * § 74 Abs 2 Z 2: „die Partei von dem Ausschließungsgrund Kenntnis erlangt hat (§ 73 Abs. 1 Z 3),“
  * § 74 Abs 2 Z 3: „das strafgerichtliche Urteil oder der die Einstellung eines strafgerichtlichen Verfahrens aussprechende Beschluss in Rechtskraft erwachsen ist (§ 73 Z 4) oder“
  * § 74 Abs 2 Z 4: „die Partei imstande war, die rechtskräftige Entscheidung zu benützen oder die ihr bekannt gewordenen Tatsachen und Beweismittel bei Gericht vorzubringen (§ 73 Abs. 1 Z 5 und 6).“
  * § 74 Abs 3: „Wurde vor dem Abänderungsantrag zur Beseitigung der Wirkungen des Beschlusses ein anderer Antrag gestellt oder von einer nicht aktenkundigen Partei Rekurs erhoben, so beginnt im Falle der Zurückweisung dieses Antrags oder Rekurses die vierwöchige Frist erst mit dem Eintritt der Rechtskraft des Zurückweisungsbeschlusses.“
  * § 74 Abs 4: „Die Frist beginnt jedenfalls nicht vor Rechtskraft des abzuändernden Beschlusses.“
  * § 74 Abs 5: „Nach Ablauf von zehn Jahren nach dem Eintritt der Rechtskraft der Entscheidung kann der Abänderungsantrag nur mehr in den Fällen des § 73 Abs. 1 Z 1 und 2 angebracht werden.“
* **§ 75 AußStrG:**
  * § 75 Abs 1 Satz 1: „Der Abänderungsantrag hat neben den allgemeinen Erfordernissen eines Anbringens zu enthalten:“
  * § 75 Abs 1 Z 1: „die Bezeichnung des Beschlusses, dessen Abänderung begehrt wird;“
  * § 75 Abs 1 Z 2: „die Gründe, weshalb die Abänderung beantragt wird;“
  * § 75 Abs 1 Z 3: „Angaben über die Umstände, aus welchen sich die Einhaltung der Frist nach § 74 ergibt.“
  * § 75 Abs 2 Satz 1: „Der Antrag muss erkennen lassen, welche andere Entscheidung angestrebt wird.“
  * § 75 Abs 2 Satz 2: „§ 9 Abs. 2 und 3 ist anzuwenden.“
* **§ 76 AußStrG:**
  * § 76 Abs 1 Satz 1: „Der Antrag ist bei dem Gericht einzubringen, das zuletzt in erster Instanz als erkennendes Gericht tätig war.“
  * § 76 Abs 1 Satz 2: „Ist die Zuständigkeit in erster Instanz inzwischen auf ein anderes Gericht übergegangen, so ist der Antrag bei diesem einzubringen.“
  * § 76 Abs 2: „Das Gericht erster Instanz hat über den Abänderungsantrag zu entscheiden, auch wenn der abzuändernde Beschluss von einem Gericht höherer Instanz gefällt wurde.“
* **§ 77 AußStrG:**
  * § 77 Abs 1: „Ist der Abänderungsantrag unzulässig, so hat ihn das Gericht zurückzuweisen.“
  * § 77 Abs 2 Satz 1: „Liegt ein Abänderungsgrund vor, so ist der Beschluss im Rahmen des Antrags so weit abzuändern, als er vom Abänderungsgrund betroffen ist.“
  * § 77 Abs 2 Satz 2: „Zu Ungunsten der Partei, die die Abänderung begehrt, können Beschlüsse nur in Verfahren, die auch von Amts wegen eingeleitet werden können, abgeändert werden.“
  * § 77 Abs 2 Satz 3: „Sonst ist der Abänderungsantrag abzuweisen, wenn keine für den Antragsteller günstigere Entscheidung über die Sache zu fällen wäre.“
  * § 77 Abs 3: „Die Abänderung rechtsgestaltender Beschlüsse wirkt dritten Personen gegenüber nicht zurück.“
* **Ausschlüsse an anderer Stelle:**
  * § 90 Abs 2 Satz 1: „Im Verfahren über die Annahme an Kindes statt ist ein Abänderungsantrag nicht zulässig und werden Kosten nicht ersetzt.“
  * § 107 Abs 1 Z 4: „findet ein Abänderungsverfahren nicht statt.“
  * § 111d Abs 1 Satz 1: „Im Übrigen sind die Bestimmungen des 7. Abschnitts sinngemäß auch auf Verfahren nach dem HKÜ anzuwenden.“
  * § 139 Abs 2: „Ein Kostenersatz und ein Abänderungsverfahren finden nicht statt.“
  * § 180 Abs 2: „Nach Rechtskraft der Einantwortung findet kein Abänderungsverfahren statt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text, bis zu 50 Treffer je Paragraf (§ 72: 44, § 73: 98, davon 50, § 74: 8, § 75: 15, § 76: 1, § 77: 34 Treffer). VfGH zu §§ 72 bis 74 abgefragt. Die Rechtssätze sind nur im Wortlaut gelesen. Sehr viele Treffer zu §§ 73 bis 77 betreffen das AußStrG 1854 (Verlassenschaft).
* § 72, OGH **RS0129368** (`ECLI:AT:OGH0002:2014:RS0129368`, 7Ob16/14z; 2016-08-30): »Kann das mit dem Abänderungsantrag angestrebte Ziel auch anders erreicht werden (mit welchem Antrag auch immer), so ist der Abänderungsantrag jedenfalls unzulässig und ohne inhaltliche Prüfung zurückzuweisen.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Abaenderungsantrag.abaenderungStatthaft72`: anders erreichbar heißt unzulässig.
* § 72, OGH **RS0126542** (`ECLI:AT:OGH0002:2010:RS0126542`, 1Ob155/10s; 6Ob16/14t; 2Ob98/19d; 2023-05-25): »Da die Bestimmungen über den Abänderungsantrag nach den §§ 72 ff AußStrG 2005 jenen der ZPO nachgebildet sind, gilt der Grundsatz, dass ein in „Scheinrechtskraft“ erwachsener Beschluss (in den Fällen der nicht erkannten Prozessunfähigkeit) nicht mit einem ordentlichen Rechtsmittel, sondern nur mit einem Abänderungsantrag bekämpfbar ist, auch für das Außerstreitverfahren nach dem AußStrG 2005.« Einordnung: ein Beschluss in Scheinrechtskraft; nicht modelliert.
* § 72, OGH **RS0126208** (`ECLI:AT:OGH0002:2010:RS0126208`, 5Ob148/10s; 5Ob141/10m; 5Ob105/12w; 2024-03-05): »Auch für das Abänderungsverfahren nach den §§ 72 ff AußStrG gilt hinsichtlich der für das Rechtsmittelverfahren maßgeblichen Streitwertgrenzen und Bewertungsvorschriften, dass der Wert des Entscheidungsgegenstands im abzuändernden Verfahren mit dem Wert des Entscheidungsgegenstands im Abänderungsverfahren identisch ist. Es bedarf daher im Abänderungsverfahren keiner neuerlichen Bewertung durch das Rekursgericht. Eine dennoch vorgenommene Bewertung ist unbeachtlich.« Einordnung: Wertgrenzen und Bewertung im Abänderungsverfahren wie beim abzuändernden Beschluss; nicht modelliert.
* § 73, OGH **RS0120566** (`ECLI:AT:OGH0002:2006:RS0120566`, 8Ob21/05d; 8Nc5/06m; 3Ob48/06i; 2026-07-02): »Sowohl eine Wiederaufnahmsklage gemäß § 530 ZPO als auch der Abänderungsantrag nach § 73 AußStrG können nur gegen eine die Sache erledigende Entscheidung erhoben werden. Gegen verfahrensrechtliche Zwischenentscheidungen - wie hier die Entscheidung über den Ablehnungsantrag - finden diese Rechtsbehelfe nicht statt.« Einordnung: im Modell berücksichtigt: nur Sachbeschlüsse (`AustrianLawLean.AussStrG.Abaenderungsantrag.abaenderungStatthaft72`).
* § 73, OGH **RS0124752** (`ECLI:AT:OGH0002:2009:RS0124752`, 10Ob12/09a; 5Ob131/11t; 3Ob108/14z; 2026-02-23): »Die in § 73 Abs 1 Z 6 AußStrG genannten Gründe eines Abänderungsantrags entsprechen dem Wiederaufnahmsklagegrund nach § 530 Abs 1 Z 7 ZPO. Die neuen Tatsachen müssen im vorangegangenen Verfahren bereits entstanden oder vorhanden gewesen sein. Bei den neuen Beweismitteln kommt es nicht darauf an, wann diese entstanden sind; sie müssen sich nur auf Tatsachen beziehen, die schon vor Verfahrensabschluss erster Instanz vorhanden waren.« Einordnung: im Modell berücksichtigt: Z 6 wie § 530 Abs 1 Z 7 ZPO, die Tatsachen müssen schon entstanden sein (Eingabe).
* § 73, OGH **RS0143737** (`ECLI:AT:OGH0002:2026:RS0143737`, 3Ob14/26v; 2026-02-23): »Wird der Vertrag zwar erst nach dem Schluss der Verhandlung im Vorprozess beseitigt, dies aber mit Wirkung ex tunc, also rückwirkend, so hat der Richter des Vorverfahrens ex post betrachtet auf einer falschen Grundlage entschieden, weshalb in diesem Fall nur die Wiederaufnahme des Vorprozesses zur Verfügung steht.« Einordnung: rückwirkende Vertragsaufhebung; nicht modelliert (ZPO).
* § 74, OGH **RS0044635** (`ECLI:AT:OGH0002:1978:RS0044635`, 7Ob730/78; 3Ob612/79; 4Ob157/85 (4Ob158/85); 2026-05-26): »Die Frist des § 534 Abs 2 Z 4 ZPO nimmt ihren Anfang erst dann, wenn der Wiederaufnahmskläger die neuen Beweismittel so weit kennt, dass er ihre Eignung für ein allfälliges Verfahren auch prüfen kann.« Einordnung: Fristbeginn nach Kenntnis der Eignung des Beweismittels (ZPO); im Modell der Tag, an dem die Partei imstande war (Eingabe).
* § 74, OGH **RS0044790** (`ECLI:AT:OGH0002:1986:RS0044790`, 4Ob157/85 (4Ob158/85); 10ObS371/01h; 1Ob125/04w; 2026-02-23): »Bei Tatsachenbehauptungen ist entscheidend, wann die Partei Kenntnis von diesen Tatsachen erlangt. Die Partei muss nicht die absolute Gewissheit vom Vorhandensein der Tatsache haben, es genügt vielmehr ein höherer Grad von Wahrscheinlichkeit, der objektiv gesehen die Wiederaufnahme rechtfertigt und dessen Außerachtlassung als Verschulden im Sinne des § 530 Abs 2 ZPO zugerechnet werden müsste.« Einordnung: zum Grad der Kenntnis (ZPO); nicht modelliert.
* § 76, OGH **RS0122775** (`ECLI:AT:OGH0002:2007:RS0122775`, 2Ob170/07z; 2022-11-18): »Ein beim Obersten Gerichtshof eingebrachter Abänderungsantrag ist nach § 44 Abs 1 JN dem zuständigen Erstgericht zu überweisen.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Abaenderungsantrag.zustaendig76`: der beim OGH eingebrachte Antrag ist zu überweisen.
* § 77, OGH **RS0124754** (`ECLI:AT:OGH0002:2009:RS0124754`, 10Ob12/09a; 3Ob14/26v; 2026-02-23): »Im Verfahren über den Abänderungsantrag nach den §§72ff AußStrG ist (anders als bei der Wiederaufnahme nach den §§530ff ZPO) keine Zweiteilung des Verfahrens in Aufhebungsverfahren und Erneuerungsverfahren vorgesehen, sondern im Verfahren ist auch sogleich zu prüfen, ob die geltend gemachten Umstände über ihre abstrakte Eignung zur Herbeiführung einer Änderung der im vorangegangenen Verfahren ergangenen Entscheidung hinaus tatsächlich im konkreten Verfahren zu einer günstigeren Entscheidung führen würden, also eine inhaltlich andere Entscheidung zu Gunsten des Abänderungswerbers zu fällen wäre. Ist dies der Fall, so ist der Beschluss abzuändern. Andernfalls ist der Abänderungsantrag abzuweisen.« Einordnung: keine Zweiteilung in Aufhebungs- und Erneuerungsverfahren; nicht modelliert.

Gelesen und ohne Beitrag: Schiedsverfahren und Wiederaufnahme im Zivilprozess (RS0134131, RS0153239, RS0044411, RS0044437, RS0044676, RS0042409, RS0042445), Verlassenschaft, Kurator und Kindesverfahren (RS0128912, RS0022006, RS0006519, RS0022002, RS0111506, RS0007673, RS0105783, RS0007671, RS0099232, RS0006745, RS0006746, RS0007676, RS0007679, RS0007686, RS0111824, RS0007702, RS0006449, RS0007701, RS0007691, RS0007697, RS0007732, RS0006756, RS0008117, RS0099395, RS0110922, RS0007710, RS0007714, RS0007706, RS0107527, RS0134393).

## Spannungen

**Wortlautfrage.** § 74 Abs 2 Z 3 verweist auf „§ 73 Z 4“ statt auf § 73 Abs 1 Z 4; das Modell liest Abs 1 Z 4.

## Befunde

* **Befund:** Beim Abänderungsantrag ist für das Frühjahr 2020 nicht entschieden, ob die Frist neu lief oder nur pausierte; wer dazwischen lag, bekommt die Antwort `offen` (`ausstr_frist74_fruehjahr2020`).
* **Die Zehnjahresgrenze lässt nur Z 1 und 2 (`ausstr_frist74_zehn_jahre`).**
* **Die Frist beginnt nie vor der Rechtskraft (`ausstr_frist74_nie_vor_rechtskraft`) und nie vor dem Ereignis nach Abs 2 (`ausstr_frist74_nie_vor_ereignis`).** Die Zurückweisung nach Abs 3 schiebt nur auf („erst mit“); Abs 3 nennt keine Beschränkung auf einzelne Gründe des Abs 2.
* **Fünf Stellen des Gesetzes schließen die Abänderung für einzelne Verfahren aus (`ausstr_verfahrensart72`).** § 139 Abs 2 steht im Abschnitt über die Vermögensrechte von Personen unter gesetzlicher Vertretung, nicht bei der Bestellung des Erwachsenenvertreters.
* **Z 1 bis 4 scheiden bei früherer Gelegenheit oder erfolgloser Geltendmachung aus, Z 5 und 6 verlangen Verschuldensfreiheit (`ausstr_grund73`).**

## Annahmen

* Ob die Wirkungen anders beseitigt werden können, ob die Voraussetzungen des § 530 Abs 1 Z 1 bis 5 ZPO vorliegen und ob die Partei ohne Verschulden war, sind Wertungen.
* Die vier Wochen rechnet `AussStrG.Fristen.wochenfrist23` (§ 23), ein Ende an einem freien Tag rückt. Für das Frühjahr 2020 rechnet `fristende74` den Neubeginn am 1. Mai (§ 1 1. COVID-19-JuBG), `fristende74Gehemmt` die bloße Hemmung (§ 2); welche gilt, ist nicht entschieden (Lesart § 1 liegt näher, weil der Antrag ein gerichtliches Verfahren fortsetzt; § 2 nennt aber ‚einen Antrag zu erheben‘), `rechtzeitig74` sagt dazwischen `offen`; das Zehnjahresende am Kalendertag rückt nicht sicher, dazwischen offen.

## Mutationstest

Nachlauf 25. Dezember 2026 (Fristen im Frühjahr 2020, nur die geänderten Definitionen, `-j 1`): `fristende74Gehemmt`, `rechtzeitig74`: 15 Mutanten, 12 gültig, 11 getötet, 1 überlebt, 3 ungültig. Der Überlebende ändert den Karfreitag-Schalter, der bei `zpo126` keine Wirkung hat (gleichwertig).

## Nicht modelliert

* **Ausschlüsse außerhalb des AußStrG** (Sondergesetze).
* **§ 73 Abs 1 Z 4** im Inhalt: § 530 Abs 1 Z 1 bis 5 ZPO (`ZPO.NichtigkeitWiederaufnahme529` und verwandte Module).
* **§ 75 Abs 2 Satz 2** (§ 9 Abs 2 und 3, `AussStrG.Einleitung`), **§ 76 Abs 2** (das Gericht erster Instanz entscheidet auch über Beschlüsse höherer Instanz).

@nicht-modelliert p76/abs2: Zuweisung an das Gericht erster Instanz ohne Voraussetzung und Ausnahme.
@nicht-modelliert p75/abs2/satz2: Verweis auf § 9 Abs 2 und 3 (Umdeutung von Anträgen), in Einleitung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 72 bis 77 AußStrG, §§ 90, 107, 111d, 139, 180, 203 Abs 8 AußStrG, OGH RS0129368, RS0124752, RS0122775 (Abänderungsantrag: Subsidiarität, Gründe, Fristen, Entscheidung) | `ausstr_frist74_zehn_jahre`, `ausstr_grund73`, `ausstr_entscheidung77`

namespace AustrianLawLean.AussStrG.Abaenderungsantrag

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AussStrG.Fristen (wochenfrist23 verschoben)

/-- Die Verfahrensart, soweit das AußStrG den Abänderungsantrag ausschließt. Spätere Pakete schließen ihre Verfahren hier an. -/
inductive Verfahrensart72 where
  /-- Annahme an Kindes statt (§ 90 Abs 2). -/
  | annahmeAnKindesStatt
  /-- Obsorge oder persönliche Kontakte (§ 107 Abs 1 Z 4). -/
  | obsorgeOderKontakte
  /-- Verfahren nach dem Haager Kindesentführungsübereinkommen (§ 111d Abs 1 mit § 107 Abs 1 Z 4; Lesart: die Bestimmungen des 7. Abschnitts gelten sinngemäß). -/
  | kindesrueckfuehrung
  /-- Vermögensrechte von Personen unter gesetzlicher Vertretung (§ 139 Abs 2). -/
  | vermoegensrechteGesetzlichVertretener
  /-- Verlassenschaft (§ 180 Abs 2): nach Rechtskraft der Einantwortung ausgeschlossen. -/
  | verlassenschaft (einantwortungRechtskraeftig : Bool)
  /-- Keines der genannten Verfahren. -/
  | andere
  deriving DecidableEq, Repr

/-- Schließt eine Stelle des AußStrG die Abänderung in diesem Verfahren aus? -/
def abaenderungAusgeschlossen : Verfahrensart72 → Bool
  | .annahmeAnKindesStatt | .obsorgeOderKontakte | .kindesrueckfuehrung | .vermoegensrechteGesetzlichVertretener => true
  | .verlassenschaft rechtskraeftig => rechtskraeftig
  | .andere => false

/-- **§ 72 mit § 73 Abs 1:** Ist der Abänderungsantrag überhaupt statthaft? Nicht in den Verfahren, in denen das AußStrG ihn ausschließt; sonst nur bei Sachbeschlüssen nach Rechtskraft, deren Wirkungen nicht durch ein anderes gerichtliches Verfahren beseitigt werden können (RS0129368).
    * @key 20003047/p72/t1 -/
def abaenderungStatthaft72 (art : Verfahrensart72) (sachbeschluss rechtskraeftig : Bool) (durchAnderesVerfahrenBeseitigbar : Wertung) : Ausgang :=
  if abaenderungAusgeschlossen art || !sachbeschluss || !rechtskraeftig then .ausgeschlossen
  else match durchAnderesVerfahrenBeseitigbar with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen

/-- Die Abänderungsgründe des § 73 Abs 1. -/
inductive Grund73 where
  /-- Z 1: nicht vertreten. -/
  | nichtVertreten
  /-- Z 2: nicht gesetzlich vertreten ohne Genehmigung. -/
  | nichtGesetzlichVertreten
  /-- Z 3: ausgeschlossener oder abgelehnter Entscheider. -/
  | ausgeschlossenerRichter
  /-- Z 4: § 530 Abs 1 Z 1 bis 5 ZPO. -/
  | wiederaufnahme530
  /-- Z 5: frühere rechtskräftige Entscheidung. -/
  | fruehereEntscheidung
  /-- Z 6: neue Tatsachen oder Beweismittel. -/
  | neueTatsachen
  deriving DecidableEq, Repr

/-- Die Ziffer des Grundes. -/
def Grund73.ziffer : Grund73 → Nat
  | .nichtVertreten => 1
  | .nichtGesetzlichVertreten => 2
  | .ausgeschlossenerRichter => 3
  | .wiederaufnahme530 => 4
  | .fruehereEntscheidung => 5
  | .neueTatsachen => 6

/-- Die Lage zum Grund. -/
structure Grundlage73 where
  /-- Der Grund selbst liegt tatsächlich vor (Z 6: die neue Tatsache hätte eine günstigere Entscheidung herbeigeführt). -/
  tatbestand : Wertung
  /-- Bereits im früheren Verfahren hätte er geltend gemacht werden können. -/
  haetteGeltendGemachtWerdenKoennen : Wertung
  /-- Er wurde ohne Erfolg geltend gemacht. -/
  ohneErfolgGeltendGemacht : Bool
  /-- Ohne Verschulden außerstande, ihn früher geltend zu machen. -/
  ohneVerschuldenAusserstande : Wertung

/-- **§ 73 Abs 1 bis 3:** Liegt der Grund vor? Z 1 bis 4: Tatbestand und weder früher möglich noch ohne Erfolg geltend gemacht (Abs 2). Z 5 und 6: Tatbestand und ohne Verschulden außerstande (Abs 3).
    * @key 20003047/p73/abs1/satz1
    * @key 20003047/p73/abs1/z1
    * @key 20003047/p73/abs1/z2
    * @key 20003047/p73/abs1/z3
    * @key 20003047/p73/abs1/z4
    * @key 20003047/p73/abs1/z5
    * @key 20003047/p73/abs1/z6
    * @key 20003047/p73/abs2
    * @key 20003047/p73/abs3 -/
def grundLiegtVor73 (g : Grund73) (l : Grundlage73) : Wertung :=
  if g.ziffer ≤ 4 then
    Wertung.und l.tatbestand (Wertung.und (Wertung.nicht l.haetteGeltendGemachtWerdenKoennen) (Wertung.ofBool (!l.ohneErfolgGeltendGemacht)))
  else Wertung.und l.tatbestand l.ohneVerschuldenAusserstande

/-- Die Ereignisse, die für die Frist des § 74 zählen. -/
structure Fristlage74 where
  /-- Das Ereignis nach Abs 2 (wirksame Zustellung, Kenntnis des Ausschließungsgrunds, Rechtskraft des Strafurteils oder Einstellungsbeschlusses, Fähigkeit zur Benützung). -/
  ereignis : Tag
  /-- Rechtskraft des abzuändernden Beschlusses. -/
  rechtskraft : Tag
  /-- Rechtskraft der Zurückweisung eines vorher gestellten anderen Antrags oder Rekurses (Abs 3). -/
  rechtskraftDerZurueckweisung : Option Tag

/-- **§ 74 Abs 2 bis 4:** Der Beginn der Frist: das Ereignis; bei früherem Antrag nicht vor der Rechtskraft seiner Zurückweisung; nie vor der Rechtskraft des Beschlusses. Der späteste der Tage zählt.
    * @key 20003047/p74/abs2/satz1
    * @key 20003047/p74/abs2/z1
    * @key 20003047/p74/abs2/z2
    * @key 20003047/p74/abs2/z3
    * @key 20003047/p74/abs2/z4
    * @key 20003047/p74/abs3
    * @key 20003047/p74/abs4 -/
def fristbeginn74 (l : Fristlage74) : Tag :=
  let e := match l.rechtskraftDerZurueckweisung with
    | some z => max l.ereignis z
    | none => l.ereignis
  max e l.rechtskraft

/-- **§ 74 Abs 1:** Letzter Tag der Vierwochenfrist, berechnet nach § 23.
    Das ist das Ende nach § 1 Abs 1 1. COVID-19-JuBG (im Frühjahr 2020 unterbrochene Frist läuft ab 1. Mai 2020 neu; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert), also das spätere der beiden möglichen Enden. Ob der Abänderungsantrag nur nach § 2 gehemmt war, ist nicht entschieden (`fristende74Gehemmt`); das Urteil über die Rechtzeitigkeit gibt `rechtzeitig74`.
    * @key 20011087/p1/abs1
    * @key 20003047/p74/abs1 -/
def fristende74 (k : Fristkalender) (l : Fristlage74) : Tag :=
  letzterTag (fun a => wochenfrist23 k a 4) (fristbeginn74 l)

/-- **§ 74 Abs 1 mit § 2 1. COVID-19-JuBG:** Letzter Tag, wäre die Frist im Frühjahr 2020 nur gehemmt worden: Die Tage vom 22. März bis 30. April 2020, in die sie reicht, sind nicht eingerechnet (`AHG.Haftung.covidTage`); dann Verschiebung nach § 126 Abs 2 ZPO. Das Ende der Frist vor der Verschiebung entscheidet, ob sie in den Zeitraum reicht (enger gelesen als § 1).
    * @key 20011087/p2
    * @key 20003047/p74/abs1 -/
def fristende74Gehemmt (k : Fristkalender) (l : Fristlage74) : Tag :=
  let a := fristbeginn74 l
  wochenfrist23 k (a + AHG.Haftung.covidTage .zpo126 k true false a (a + 28)) 4

/-- **§ 74 Abs 1:** Ist der Antrag am Tag `einbringung` rechtzeitig? Bis zum Ende bei bloßer Hemmung (`fristende74Gehemmt`) `besteht`, nach dem Ende nach § 1 (`fristende74`) `ausgeschlossen`, dazwischen `offen` (§ 1 oder § 2 1. COVID-19-JuBG nicht entschieden). Außerhalb des Frühjahrs 2020 fallen beide Enden zusammen.
    * @key 20003047/p74/abs1
    * @key 20011087/p1/abs1
    * @key 20011087/p2 -/
def rechtzeitig74 (k : Fristkalender) (l : Fristlage74) (einbringung : Tag) : Ausgang :=
  if einbringung ≤ fristende74Gehemmt k l then .besteht
  else if einbringung ≤ fristende74 k l then .offen
  else .ausgeschlossen

/-- **§ 74 Abs 5:** Ist der Antrag nach Ablauf von zehn Jahren ab Rechtskraft noch möglich? Nur in den Fällen des § 73 Abs 1 Z 1 und 2. ‚zehnJahreEnde‘ ist der letzte Tag der zehn Jahre, ‚k‘ dient der Verschiebung
    eines Endes an einem freien Tag, die der Gesetzestext nicht anordnet: dazwischen offen.
    * @key 20003047/p74/abs5 -/
def nachZehnJahren74 (k : Fristkalender) (g : Grund73) (zehnJahreEnde einbringung : Tag) : Ausgang :=
  if g.ziffer ≤ 2 || einbringung ≤ zehnJahreEnde then .besteht
  else if einbringung ≤ verschoben k zehnJahreEnde then .offen
  else .ausgeschlossen

/-- **§ 74 Abs 5:** Der letzte Tag der zehn Jahre nach Rechtskraft (Datumsrechnung).
    * @key 20003047/p74/abs5 -/
def zehnJahreEnde74 (rechtskraft : Datum) : Datum := rechtskraft.plusMonate 120

/-- Die Angaben des Abänderungsantrags (§ 75). -/
structure Antrag75 where
  /-- Z 1: Bezeichnung des Beschlusses. -/
  beschluss : Bool
  /-- Z 2: die Gründe. -/
  gruende : Bool
  /-- Z 3: Umstände zur Einhaltung der Frist. -/
  fristangaben : Bool
  /-- Abs 2: welche andere Entscheidung angestrebt wird. -/
  begehren : Bool

/-- **§ 75 Abs 1 und 2 Satz 1:** Vollständig?
    * @key 20003047/p75/abs1/satz1
    * @key 20003047/p75/abs1/z1
    * @key 20003047/p75/abs1/z2
    * @key 20003047/p75/abs1/z3
    * @key 20003047/p75/abs2/satz1 -/
def antragVollstaendig75 (a : Antrag75) : Bool := a.beschluss && a.gruende && a.fristangaben && a.begehren

/-- Wo der Antrag einzubringen ist. -/
inductive Gericht76 where
  /-- Das zuletzt in erster Instanz tätige Gericht. -/
  | letztesErstgericht
  /-- Das Gericht, auf das die Zuständigkeit übergegangen ist. -/
  | nachfolgendesGericht
  deriving DecidableEq, Repr

/-- **§ 76 Abs 1:** Das Gericht: das zuletzt in erster Instanz erkennende, nach Zuständigkeitsübergang das neue.
    * @key 20003047/p76/abs1/satz1
    * @key 20003047/p76/abs1/satz2 -/
def zustaendig76 (zustaendigkeitUebergegangen : Bool) : Gericht76 :=
  if zustaendigkeitUebergegangen then .nachfolgendesGericht else .letztesErstgericht

/-- Die Entscheidung über den Antrag. -/
inductive Entscheidung77 where
  | zurueckweisen
  /-- Im Rahmen des Antrags abändern, soweit der Grund trägt. -/
  | abaendern
  | abweisen
  | offen
  deriving DecidableEq, Repr

/-- **§ 77 Abs 1 und 2:** Unzulässig: zurückweisen. Liegt ein Grund vor: abändern, außer es wäre nur zu Ungunsten in einem nicht amtswegigen Verfahren; sonst abweisen, wenn keine günstigere Sachentscheidung zu fällen wäre.
    * @key 20003047/p77/abs1
    * @key 20003047/p77/abs2/satz1
    * @key 20003047/p77/abs2/satz2
    * @key 20003047/p77/abs2/satz3 -/
def entscheidung77 (unzulaessig : Bool) (grund : Wertung) (vonAmtsWegenEinleitbar : Bool) (guenstigereEntscheidung : Wertung) : Entscheidung77 :=
  if unzulaessig then .zurueckweisen
  else match grund with
    | .nein => .abweisen
    | .offen => .offen
    | .ja =>
      if vonAmtsWegenEinleitbar then .abaendern
      else match guenstigereEntscheidung with
        | .ja => .abaendern
        | .nein => .abweisen
        | .offen => .offen

/-- **§ 77 Abs 3:** Wirkt die Abänderung eines rechtsgestaltenden Beschlusses gegen Dritte zurück? Nein.
    * @key 20003047/p77/abs3 -/
def rueckwirkungGegenDritte77 (rechtsgestaltend : Bool) : Ausgang := if rechtsgestaltend then .ausgeschlossen else .nichtGeregelt

theorem ausstr_statthaft72 :
    abaenderungStatthaft72 .andere true true .nein = .besteht ∧ abaenderungStatthaft72 .andere true true .ja = .ausgeschlossen ∧ abaenderungStatthaft72 .andere true true .offen = .offen ∧
    abaenderungStatthaft72 .andere false true .nein = .ausgeschlossen ∧ abaenderungStatthaft72 .andere true false .nein = .ausgeschlossen := by decide

theorem ausstr_verfahrensart72 :
    abaenderungStatthaft72 .annahmeAnKindesStatt true true .nein = .ausgeschlossen ∧ abaenderungStatthaft72 .obsorgeOderKontakte true true .nein = .ausgeschlossen ∧
    abaenderungStatthaft72 .kindesrueckfuehrung true true .nein = .ausgeschlossen ∧ abaenderungStatthaft72 .vermoegensrechteGesetzlichVertretener true true .nein = .ausgeschlossen ∧
    abaenderungStatthaft72 (.verlassenschaft true) true true .nein = .ausgeschlossen ∧ abaenderungStatthaft72 (.verlassenschaft false) true true .nein = .besteht := by decide

theorem ausstr_grund73 :
    grundLiegtVor73 .nichtVertreten ⟨.ja, .nein, false, .nein⟩ = .ja ∧ grundLiegtVor73 .wiederaufnahme530 ⟨.ja, .ja, false, .ja⟩ = .nein ∧
    grundLiegtVor73 .ausgeschlossenerRichter ⟨.ja, .nein, true, .ja⟩ = .nein ∧ grundLiegtVor73 .wiederaufnahme530 ⟨.ja, .offen, false, .ja⟩ = .offen ∧
    grundLiegtVor73 .fruehereEntscheidung ⟨.ja, .ja, true, .ja⟩ = .ja ∧ grundLiegtVor73 .neueTatsachen ⟨.ja, .nein, false, .nein⟩ = .nein ∧
    grundLiegtVor73 .neueTatsachen ⟨.nein, .nein, false, .ja⟩ = .nein ∧ grundLiegtVor73 .nichtGesetzlichVertreten ⟨.offen, .nein, false, .ja⟩ = .offen := by decide

theorem ausstr_ziffern73 :
    Grund73.ziffer .nichtVertreten = 1 ∧ Grund73.ziffer .nichtGesetzlichVertreten = 2 ∧ Grund73.ziffer .ausgeschlossenerRichter = 3 ∧
    Grund73.ziffer .wiederaufnahme530 = 4 ∧ Grund73.ziffer .fruehereEntscheidung = 5 ∧ Grund73.ziffer .neueTatsachen = 6 := by decide

theorem ausstr_frist74_beginn :
    fristbeginn74 ⟨20, 10, none⟩ = 20 ∧ fristbeginn74 ⟨5, 10, none⟩ = 10 ∧ fristbeginn74 ⟨5, 10, some 30⟩ = 30 ∧ fristbeginn74 ⟨50, 10, some 30⟩ = 50 ∧
    fristbeginn74 ⟨5, 40, some 30⟩ = 40 := by decide

theorem ausstr_frist74_nie_vor_rechtskraft (l : Fristlage74) : l.rechtskraft ≤ fristbeginn74 l := by
  unfold fristbeginn74
  split <;> exact Nat.le_max_right _ _

theorem ausstr_frist74_nie_vor_ereignis (l : Fristlage74) : l.ereignis ≤ fristbeginn74 l := by
  unfold fristbeginn74
  split
  · exact Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_left _ _)
  · exact Nat.le_max_left _ _

theorem ausstr_frist74_vier_wochen :
    fristende74 kalender2026 ⟨tagNr 2026 3 5, tagNr 2026 3 1, none⟩ = tagNr 2026 4 2 ∧
    fristende74 kalender2026 ⟨tagNr 2026 3 6, tagNr 2026 3 1, none⟩ = tagNr 2026 4 7 := by decide

theorem ausstr_frist74_zehn_jahre :
    nachZehnJahren74 kalender2026 .neueTatsachen (tagNr 2026 4 4) (tagNr 2026 4 4) = .besteht ∧
    nachZehnJahren74 kalender2026 .neueTatsachen (tagNr 2026 4 4) (tagNr 2026 4 7) = .offen ∧
    nachZehnJahren74 kalender2026 .neueTatsachen (tagNr 2026 4 4) (tagNr 2026 4 8) = .ausgeschlossen ∧
    nachZehnJahren74 kalender2026 .nichtVertreten (tagNr 2026 4 4) (tagNr 2026 6 1) = .besteht ∧
    nachZehnJahren74 kalender2026 .nichtGesetzlichVertreten (tagNr 2026 4 4) (tagNr 2026 6 1) = .besteht ∧
    nachZehnJahren74 kalender2026 .ausgeschlossenerRichter (tagNr 2026 4 4) (tagNr 2026 6 1) = .ausgeschlossen ∧
    zehnJahreEnde74 ⟨2016, 3, 2⟩ = ⟨2026, 3, 2⟩ := by decide

theorem ausstr_antrag75 :
    antragVollstaendig75 ⟨true, true, true, true⟩ = true ∧ antragVollstaendig75 ⟨false, true, true, true⟩ = false ∧ antragVollstaendig75 ⟨true, false, true, true⟩ = false ∧
    antragVollstaendig75 ⟨true, true, false, true⟩ = false ∧ antragVollstaendig75 ⟨true, true, true, false⟩ = false := by decide

theorem ausstr_zustaendig76 :
    zustaendig76 false = .letztesErstgericht ∧ zustaendig76 true = .nachfolgendesGericht := by decide

theorem ausstr_entscheidung77 :
    entscheidung77 true .ja true .ja = .zurueckweisen ∧ entscheidung77 false .nein false .ja = .abweisen ∧ entscheidung77 false .offen true .ja = .offen ∧
    entscheidung77 false .ja true .nein = .abaendern ∧ entscheidung77 false .ja false .ja = .abaendern ∧ entscheidung77 false .ja false .nein = .abweisen ∧
    entscheidung77 false .ja false .offen = .offen ∧ rueckwirkungGegenDritte77 true = .ausgeschlossen ∧ rueckwirkungGegenDritte77 false = .nichtGeregelt := by decide

/-- **Frühjahr 2020, § 74 Abs 1:** Ereignis am 9. 3.: bei Hemmung Ende 18. 5. (28 Tage und 40 nicht eingerechnete, Samstag, 16. 5., verschoben), nach § 1 bis 29. 5.; dazwischen offen. Ereignis am 10. 4.: 28. 5. bzw. 29. 5. War die Frist am 22. 3. abgelaufen (Ereignis am 17. 2.: 16. 3.) oder lag das Ereignis nach dem 30. 4., gibt es keine offene Spanne. -/
theorem ausstr_frist74_fruehjahr2020 :
    fristende74Gehemmt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨(AustrianLawLean.AVG.Fristen.tagNr 2020 3 9), (AustrianLawLean.AVG.Fristen.tagNr 2020 1 2), none⟩ = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 18) ∧
    fristende74 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨(AustrianLawLean.AVG.Fristen.tagNr 2020 3 9), (AustrianLawLean.AVG.Fristen.tagNr 2020 1 2), none⟩ = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 29) ∧
    rechtzeitig74 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨(AustrianLawLean.AVG.Fristen.tagNr 2020 3 9), (AustrianLawLean.AVG.Fristen.tagNr 2020 1 2), none⟩ (AustrianLawLean.AVG.Fristen.tagNr 2020 5 18) = .besteht ∧
    rechtzeitig74 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨(AustrianLawLean.AVG.Fristen.tagNr 2020 3 9), (AustrianLawLean.AVG.Fristen.tagNr 2020 1 2), none⟩ (AustrianLawLean.AVG.Fristen.tagNr 2020 5 19) = .offen ∧
    rechtzeitig74 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨(AustrianLawLean.AVG.Fristen.tagNr 2020 3 9), (AustrianLawLean.AVG.Fristen.tagNr 2020 1 2), none⟩ (AustrianLawLean.AVG.Fristen.tagNr 2020 5 29) = .offen ∧
    rechtzeitig74 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨(AustrianLawLean.AVG.Fristen.tagNr 2020 3 9), (AustrianLawLean.AVG.Fristen.tagNr 2020 1 2), none⟩ (AustrianLawLean.AVG.Fristen.tagNr 2020 5 30) = .ausgeschlossen ∧
    fristende74Gehemmt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨(AustrianLawLean.AVG.Fristen.tagNr 2020 4 10), (AustrianLawLean.AVG.Fristen.tagNr 2020 1 2), none⟩ = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 28) ∧
    fristende74Gehemmt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨(AustrianLawLean.AVG.Fristen.tagNr 2020 2 17), (AustrianLawLean.AVG.Fristen.tagNr 2020 1 2), none⟩ = (AustrianLawLean.AVG.Fristen.tagNr 2020 3 16) ∧
    fristende74 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨(AustrianLawLean.AVG.Fristen.tagNr 2020 2 17), (AustrianLawLean.AVG.Fristen.tagNr 2020 1 2), none⟩ = (AustrianLawLean.AVG.Fristen.tagNr 2020 3 16) ∧
    fristende74Gehemmt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨(AustrianLawLean.AVG.Fristen.tagNr 2020 5 4), (AustrianLawLean.AVG.Fristen.tagNr 2020 1 2), none⟩ = fristende74 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨(AustrianLawLean.AVG.Fristen.tagNr 2020 5 4), (AustrianLawLean.AVG.Fristen.tagNr 2020 1 2), none⟩ := by decide +kernel

/-- **§ 2 1. COVID-19-JuBG, Grenztage:** Vier Wochen ab 22. 2. enden rechnerisch am Samstag, 21. 3., also vor dem Zeitraum (verschoben auf den 23. 3., nichts hinzugerechnet); ab 23. 2. rechnerisch am 22. 3.: 40 Tage dazu, 1. 5., letzter Tag 4. 5. -/
theorem ausstr_frist74_gehemmt_grenze :
    fristende74Gehemmt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨(AustrianLawLean.AVG.Fristen.tagNr 2020 2 22), (AustrianLawLean.AVG.Fristen.tagNr 2020 1 2), none⟩ = (AustrianLawLean.AVG.Fristen.tagNr 2020 3 23) ∧
    fristende74Gehemmt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨(AustrianLawLean.AVG.Fristen.tagNr 2020 2 23), (AustrianLawLean.AVG.Fristen.tagNr 2020 1 2), none⟩ = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 4) := by decide +kernel

end AustrianLawLean.AussStrG.Abaenderungsantrag
