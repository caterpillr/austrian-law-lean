import AustrianLawLean.ARG.ArbeitsruheGeltung1
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wann darf in der Wochenend- und Feiertagsruhe gearbeitet werden? (§§ 3 Abs 1, 10 bis 12a, 14, 15 ARG)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, Arbeitsruhegesetz (ARG, Gesetzesnummer `10008541`): § 3 (`NOR40090346`),
§ 10 (`NOR40196093`), § 10a (`NOR12113678`), § 11 (`NOR40196094`), § 12 (`NOR40196095`), § 12a (`NOR12113679`), § 14 (`NOR12100002`),
§ 15 (`NOR40243260`). Zum Vergleich gelesen: § 10 und § 11 in der Fassung vom 31. Juli 2017; damals galt für Anzeigen nach § 11 eine Frist von
vier Tagen statt zehn (die neue Frist gilt ab 1. August 2017, § 33a Abs 25).

Zitate:
* **§ 3 ARG:**
  * § 3 Abs 1 Satz 2: „Während dieser Zeit darf der Arbeitnehmer nur beschäftigt werden, wenn dies auf Grund der §§ 2 Abs. 2, 10 bis 18 zulässig ist.“
* **§ 10 ARG:**
  * § 10 Satz 1: „Während der Wochenend- und Feiertagsruhe dürfen Arbeitnehmer nur beschäftigt werden mit:“
  * § 10 Z 1: „der Reinigung, Instandhaltung oder Instandsetzung, soweit sich solche Arbeiten während des regelmäßigen Arbeitsablaufes nicht ohne Unterbrechung oder erhebliche Störung ausführen lassen und infolge ihres Umfanges nicht bis spätestens Samstag 15 Uhr abgeschlossen werden können;“
  * § 10 Z 2: „der Bewachung oder Wartung von Betriebsanlagen einschließlich Bergbauanlagen oder Wartung von Tieren;“
  * § 10 Z 3: „Arbeiten, die dem Brandschutz dienen;“
  * § 10 Z 4: „der gesundheitlichen Betreuung oder Versorgung mit Speisen und Getränken derjenigen Arbeitnehmer, die auf Grund der Ausnahmebestimmungen dieses Bundesgesetzes während der Wochenend- oder Feiertagsruhe beschäftigt werden dürfen;“
  * § 10 Z 5: „der Beförderung der während der Wochenend- oder Feiertagsruhe beschäftigten Arbeitnehmer zu und von der Arbeitsstelle;“
  * § 10 Z 6: „der Be- und Entlüftung, Beheizung oder Kühlung der Arbeitsräume;“
  * § 10 Z 7: „Umbauarbeiten an Betriebsanlagen einschließlich Bergbauanlagen, wenn diese aus technischen Gründen nur während des Betriebsstillstandes durchgeführt werden können und ein Betriebsstillstand außerhalb der Ruhezeiten mit einem erheblichen Schaden verbunden wäre;“
  * § 10 Z 8: „der Betreuung, Beaufsichtigung und Versorgung mit Speisen und Getränken in Internaten und Heimen, wenn diese Internate und Heime auch während der Wochenend- oder Feiertagsruhe betrieben werden.“
* **§ 10a ARG:** „Verläßt der Arbeitnehmer über Auftrag des Arbeitgebers vorübergehend seinen Dienstort (Arbeitsstätte), um an anderen Orten seine Arbeitsleistung zu erbringen, ist eine Reisebewegung während der Wochenend- und Feiertagsruhe zulässig, wenn diese zur Erreichung des Reiseziels notwendig oder im Interesse des Arbeitnehmers gelegen ist.“
* **§ 11 ARG:**
  * § 11 Abs 1 Satz 1: „Während der Wochenend- und Feiertagsruhe dürfen Arbeitnehmer in außergewöhnlichen Fällen mit vorübergehenden und unaufschiebbaren Arbeiten beschäftigt werden, soweit diese“
  * § 11 Abs 1 Z 1: „zur Abwendung einer unmittelbaren Gefahr für die Sicherheit des Lebens oder die Gesundheit von Menschen oder bei Notstand sofort vorzunehmen sind oder“
  * § 11 Abs 1 Z 2: „zur Behebung einer Betriebsstörung oder zur Verhütung des Verderbens von Gütern oder eines sonstigen unverhältnismäßigen wirtschaftlichen Schadens erforderlich sind, wenn unvorhergesehene und nicht zu verhindernde Gründe vorliegen und andere zumutbare Maßnahmen zu diesem Zweck nicht möglich sind.“
  * § 11 Abs 2 Satz 1: „Der Arbeitgeber hat die in Abs. 1 angeführten Arbeiten dem Arbeitsinspektorat binnen zehn Tagen nach Beginn der Arbeiten schriftlich anzuzeigen.“
  * § 11 Abs 2 Satz 2: „Die Anzeige hat die Gründe für die Arbeiten sowie die Anzahl der zur Arbeitsleistung benötigten Arbeitnehmer zu enthalten.“
  * § 11 Abs 3: „Zur Sicherstellung der nach Abs. 1 notwendigen Arbeiten können Bereitschaftsdienste oder Rufbereitschaften eingerichtet werden.“
  * § 11 Abs 4 Satz 1: „Der Arbeitgeber hat die Einrichtung von Bereitschaftsdiensten im Sinne des Abs. 3 unter Angabe von Gründen und der erforderlichen Anzahl der Arbeitnehmer dem Arbeitsinspektorat vorher schriftlich anzuzeigen.“
  * § 11 Abs 4 Satz 2: „Entfallen die Gründe, die für die Einrichtung maßgebend waren, so hat er dies binnen zehn Tagen dem Arbeitsinspektorat schriftlich anzuzeigen.“
* **§ 12 ARG:**
  * § 12 Abs 1 Satz 1: „Durch Verordnung sind für Arbeitnehmer in bestimmten Betrieben Ausnahmen von der Wochenend- und Feiertagsruhe für Arbeiten zuzulassen, wenn diese“
  * § 12 Abs 1 Z 1: „zur Befriedigung dringender Lebensbedürfnisse notwendig sind;“
  * § 12 Abs 1 Z 2: „im Hinblick auf während der Wochenend- oder Feiertagsruhe hervortretende Freizeit- und Erholungsbedürfnisse und Erfordernisse des Fremdenverkehrs notwendig sind;“
  * § 12 Abs 1 Z 3: „zur Bewältigung des Verkehrs notwendig sind;“
  * § 12 Abs 1 Z 4: „aus technologischen Gründen einen ununterbrochenen Fortgang erfordern;“
  * § 12 Abs 1 Z 5: „im Bergbau aus technologischen oder naturbedingten Gründen oder aus Gründen der Sicherheit einen ununterbrochenen Fortgang erfordern;“
  * § 12 Abs 1 Z 6: „wegen der Gefahr des Mißlingens von Arbeitserzeugnissen nicht aufgeschoben werden können, soweit diese Gefahr nicht durch andere Maßnahmen abgewendet werden kann oder“
  * § 12 Abs 1 Z 7: „wegen der Gefahr des raschen Verderbens von Rohstoffen nicht aufgeschoben werden können und nach der Art des Betriebes auf einen bestimmten Zeitraum beschränkt sind.“
  * § 12 Abs 2 Satz 1: „Soweit dies nach der Art der Tätigkeit zweckmäßig ist, hat die Verordnung die nach Abs. 1 zulässigen Arbeiten einzeln anzuführen und das für die Durchführung notwendige Zeitausmaß festzulegen.“
  * § 12 Abs 2 Satz 2: „Arbeiten, die im unmittelbaren Zusammenhang mit den nach Abs. 1 zulässigen Arbeiten stehen oder ohne die diese nicht durchführbar wären, sind zuzulassen, soweit sie nicht vor oder nach der Wochenend- oder Feiertagsruhe vorgenommen werden können.“
* **§ 12a ARG:**
  * § 12a Abs 1: „Der Kollektivvertrag kann weitere Ausnahmen von der Wochenend- und Feiertagsruhe zulassen, wenn dies zur Verhinderung eines wirtschaftlichen Nachteils sowie zur Sicherung der Beschäftigung erforderlich ist.“
  * § 12a Abs 2: „Soweit dies nach der Art der Tätigkeit zweckmäßig ist, hat der Kollektivvertrag die nach Abs. 1 zulässigen Arbeiten einzeln anzuführen und das für die Durchführung notwendige Zeitausmaß festzulegen.“
* **§ 14 ARG:** „Durch Verordnung sind Ausnahmen von der Wochenend- oder Feiertagsruhe für die Arbeitnehmer bestimmter Betriebe zuzulassen, wenn es das öffentliche Interesse infolge besonders schwerwiegender Umstände erfordert.“
* **§ 15 ARG:**
  * § 15 Abs 1: „Die Bundesministerin bzw. der Bundesminister für Arbeit hat auf Antrag des Arbeitgebers nach Anhörung der gesetzlichen Interessenvertretungen der Arbeitgeber und Arbeitnehmer für bestimmte Arbeitnehmer eines Betriebes eine Ausnahme von der Wochenend- und Feiertagsruhe zuzulassen, wenn dies im Einzelfall infolge der Neuerrichtung oder Änderung einer Betriebsanlage oder der Einführung eines neuen Verfahrens aus den im § 12 Abs. 1 Z 4, 6 und 7 genannten Gründen erforderlich ist.“
  * § 15 Abs 2 Satz 1: „Die Bundesministerin bzw. der Bundesminister für Arbeit hat auf Antrag des Arbeitgebers nach Anhörung der gesetzlichen Interessenvertretungen der Arbeitgeber und Arbeitnehmer für bestimmte Arbeitnehmer eines Bergbaubetriebes eine Ausnahme von den Bestimmungen der Wochenend- und Feiertagsruhe zuzulassen, wenn dies“
  * § 15 Abs 2 Z 1: „infolge der Neuerrichtung oder Änderung einer Bergbauanlage oder der Einführung eines neuen Verfahrens aus technologischen Gründen,“
  * § 15 Abs 2 Z 2: „infolge von Betriebsunterbrechungen durch außergewöhnliche Ereignisse,“
  * § 15 Abs 2 Z 3: „durch besondere Witterungseinflüsse bis zum Ausgleich entstandener Folgen,“
  * § 15 Abs 2 Z 4: „zur Überbrückung von Versorgungsengpässen oder“
  * § 15 Abs 2 Z 5: „unverzüglich zur Sicherstellung der Versorgung mit mineralischen Rohstoffen“
  * § 15 Abs 2 Schlussteil: „erforderlich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. Justiz, Norm ‚ARG §10‘: 1 Treffer (gelesen), ‚ARG §10a‘, ‚§11‘, ‚§12a‘, ‚§14‘, ‚§15‘: je 0 Treffer,
‚ARG §12‘: 5 Treffer (gelesen). VwGH, Norm ‚ARG §10‘: 5 Treffer (alle gelesen), ‚ARG §11‘: 14 Treffer (10 gelesen), ‚ARG §12‘: 8 Treffer
(Rechtssätze nicht gelesen, außer Ra 2019/11/0164 L01). Nicht abgefragt: VwGH zu §§ 14 und 15. VfGH, Volltext ‚Sonntagsarbeit Arbeitsruhegesetz‘: 3 Treffer.

* **RS0052477** (`ECLI:AT:OGH0002:1993:RS0052477`): »Die Ausnahmeregelung des § 10 Abs 1 Z 1 ARG bezieht sich sowohl auf die Wochenendruhe wie
  auch die Feiertagsruhe.«
* VwGH 4. Juli 1989, 88/08/0114 (`ECLI:AT:VWGH:1989:1988080114.X01`, zu § 10 Abs 1 Z 1): »Das Objekt der jeweiligen Reinigung, Instandhaltung
  oder Instandsetzung müssen Betriebsanlagen oder Betriebseinrichtungen sein«; die Auslagendekoration bei Umstellung des Warenangebots fällt nicht
  darunter. (Die Ziffern standen damals in einem Abs 1.)
* VwGH 1. Oktober 1996, 96/11/0098 (`ECLI:AT:VWGH:1996:1996110098.X02`, zu Z 7): »Ein erheblicher Schaden iSd § 10 Abs 1 Z 7 ARG liegt daher
  nicht im Umsatzausfall bei Weiterlaufen der betrieblichen Kosten.«
* VwGH 24. Oktober 2000, 99/11/0325 (`ECLI:AT:VWGH:2000:1999110325.X04`, zu § 11 Abs 1): Außergewöhnliche Fälle sind Ereignisse außerhalb des
  gewöhnlichen Betriebsablaufs; die Umstände »dürfen weder regelmäßig noch vorhersehbar sein«.
* VwGH 24. Oktober 2000, 99/11/0325 (`ECLI:AT:VWGH:2000:1999110325.X06`): Schärfste internationale Konkurrenz »rechtfertigt nicht die massive
  Verletzung von Arbeitnehmerschutzvorschriften«.
* VwGH 24. Oktober 2000, 99/11/0325 (`ECLI:AT:VWGH:2000:1999110325.X05`, zu § 11 Abs 2): Die Anzeigepflicht ist »zwar nicht Voraussetzung für die
  Anwendbarkeit der Ausnahmebestimmung«, erleichtert aber den Nachweis. Das Modell macht die Arbeit daher nicht von der Anzeige abhängig.
* VwGH 29. Oktober 1996, 93/11/0269 (`ECLI:AT:VWGH:1996:1993110269.X03`, zu § 11 Abs 1 Z 2): Mindereinnahmen aus geschlossenen Verkaufsstellen sind
  kein unverhältnismäßiger wirtschaftlicher Schaden.
* VwGH 21. Jänner 1997, 95/11/0327 (`ECLI:AT:VWGH:1997:1995110327.X04`): Wer die Möglichkeit eines Antrags nach § 15 Abs 1 nicht nutzt, kann sich
  für monatelange Mehrarbeit nicht auf einen außergewöhnlichen Fall berufen.
* VwGH 23. April 2021, Ra 2019/11/0164 (`ECLI:AT:VWGH:2021:RA2019110164.L01`, zu § 12 und § 1 Abs 2 ARG-Verordnung): Ausschlaggebend ist die
  Verordnung; ihr Wortlaut »setzt voraus, dass die Arbeiten nicht vor oder nach der Wochenend- oder Feiertagsruhe vorgenommen werden können«.
  Das ist die Bedingung von `zusammenhaengendeArbeit`.
* **RS0051695** (`ECLI:AT:OGH0002:1987:RS0051695`, zu § 12 und der Verordnung): Die Aufzählung der Ausnahmen ist »als Ausnahmerecht von
  Arbeitnehmerschutzbestimmungen einschränkend auszulegen.«
* **RS0051786** (`ECLI:AT:OGH0002:1987:RS0051786`, zum Ausnahmenkatalog der ARG-Verordnung): Für Kultur und Bildung ist die Aufzählung taxativ.
* VfGH 8. März 2002, B1519/01 (`ECLI:AT:VFGH:2002:B1519.2001`): Die Beschwerde gegen Strafen wegen der Beschäftigung zweier Verkäuferinnen an einem
  Sonntag wurde abgewiesen; dass die beiden freiwillig kamen, änderte daran nichts. (Kein wörtliches Zitat.)

## Spannungen

**Wortlautfragen.**
* § 10 Satz 1 sagt ‚nur‘ und zählt acht Tätigkeiten auf; die §§ 11 bis 18 und Verordnungen erlauben aber weiteres. Das Modell verneint die
  Beschäftigung daher nur, wenn der Aufrufer auch die weiteren Ausnahmen verneint, sonst `offen`.
* § 11 Abs 2 verlangt die Anzeige binnen zehn Tagen nach Beginn. Fällt das Ende auf einen freien Tag, rechnet das Modell § 33 AVG und Art 5
  EuFrÜb und gibt `offen`, wo beide auseinandergehen.

## Befunde

* **Reinigen und Instandsetzen nur mit zwei Bedingungen (`arg_z1_braucht_beides`):** Die Arbeit darf weder während des Betriebs ohne Störung
  möglich noch bis Samstag 15 Uhr fertig sein.
* **Umsatzausfall ist kein erheblicher Schaden (`arg_z7_umsatzausfall`):** Für Umbauten im Stillstand genügt der bloße Ausfall nicht (VwGH).
* **Kein Grund heißt noch nicht verboten (`arg_ohne_grund_offen`):** Ohne die hier gerechneten Gründe ist das Ergebnis `offen`, solange
  Verordnungen und Kollektivvertrag nicht ausgeschlossen sind.
* **Auch erlaubte Arbeit nur mit der nötigen Zahl (`arg_zahl_vor_grund`):** Sind mehr Leute beschäftigt als unumgänglich nötig, ist die
  Beschäftigung nicht gedeckt (§ 2 Abs 2).
* **Zehn Tage für die Anzeige (`arg_anzeige_frist`):** Vor dem 1. August 2017 waren es vier.

**Annahme:** Die Funktionen ohne Stichtag rechnen die gelesene Fassung (§§ 10, 11, 15 wurden mehrfach geändert).

**Annahmen:** Jeder Grund steht für sich; ob eine Arbeit die im Text genannte Art hat (etwa Reinigung oder Brandschutz), gibt der Aufrufer durch die
Wahl des Grundes an. Unbestimmte Begriffe sind Wertungen.

## Nicht modelliert

* Die ARG-Verordnung (BGBl. Nr. 149/1984) mit ihrem Ausnahmenkatalog rechnen die Module `ARGV`; hier ist sie ein Grund
  (`Grund.zugelassen`), dessen Deckung der Aufrufer angibt.
* @nicht-modelliert p11/abs3: Bereitschaftsdienst und Rufbereitschaft zur Sicherstellung der Arbeiten nach Abs 1 ‚können‘ eingerichtet werden;
  die Bestimmung setzt keine weitere Bedingung.
* @nicht-modelliert p12/abs2/satz1: Inhaltsgebot an den Verordnungsgeber (‚soweit zweckmäßig‘); es entscheidet über keinen Einzelfall.
* @nicht-modelliert p12/abs2/satz3: Der im Ris angegebene Vermerk zum aufgehobenen Abs 3.
* @nicht-modelliert p12a/abs2: Inhaltsgebot an den Kollektivvertrag (‚soweit zweckmäßig‘).
* Die Anzeigen nach § 11 gelten nicht für die Fälle der §§ 10, 12 bis 18.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 Abs 1, 10, 10a, 11, 12, 12a, 14, 15 ARG, OGH RS0052477, RS0051695, VwGH 96/11/0098, 99/11/0325, VfGH B1519/01 | `arg_z1_braucht_beides`, `arg_ohne_grund_offen`, `arg_zahl_vor_grund`, `arg_anzeige_frist`

set_option autoImplicit false

namespace AustrianLawLean.ARG.SonntagsarbeitGruende10

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-! ## Die Gründe des § 10 -/

/-- Der Schaden eines Betriebsstillstands außerhalb der Ruhezeiten (§ 10 Z 7). -/
inductive Schaden where
  /-- Nur der Umsatzausfall bei weiterlaufenden Kosten (VwGH 96/11/0098: nicht erheblich). -/
  | nurUmsatzausfall
  /-- Ein anderer Schaden; ob er erheblich ist, ist eine Beurteilung. -/
  | sonstiger (erheblich : Wertung)
  deriving DecidableEq, Repr

/-- Die außergewöhnlichen Fälle des § 11 Abs 1. -/
inductive Notfall where
  /-- Z 1: Gefahr für Leben oder Gesundheit oder Notstand, sofort vorzunehmen. -/
  | gefahr (sofortNoetig : Wertung)
  /-- Z 2: Betriebsstörung, Verderb oder unverhältnismäßiger wirtschaftlicher Schaden. -/
  | schaden (erforderlich unvorhergesehenNichtVerhinderbar andereMassnahmenNichtMoeglich : Wertung)
  deriving DecidableEq, Repr

/-- § 12 Abs 1: Die Zwecke, für die eine Verordnung Ausnahmen zuzulassen hat. -/
inductive Zweck12 where
  | dringendeLebensbeduerfnisse (notwendig : Wertung)
  | freizeitUndFremdenverkehr (notwendig : Wertung)
  | verkehr (notwendig : Wertung)
  | technologischUnunterbrochen (erfordert : Wertung)
  | bergbauUnunterbrochen (erfordert : Wertung)
  | misslingen (gefahr andersAbwendbar : Wertung)
  | verderben (gefahrRasch befristet : Wertung)
  deriving DecidableEq, Repr

/-- Ein Grund, der die Beschäftigung in der Wochenend- oder Feiertagsruhe tragen kann. -/
inductive Grund where
  /-- § 10 Z 1: Reinigung, Instandhaltung oder Instandsetzung. `anBetriebsanlage` nach VwGH 88/08/0114. -/
  | z1 (anBetriebsanlage nichtImAblaufOhneStoerung nichtBisSamstag15 : Wertung)
  /-- § 10 Z 2: Bewachung oder Wartung von Betriebsanlagen oder Tieren. -/
  | z2Bewachung
  /-- § 10 Z 3: Brandschutz. -/
  | z3Brandschutz
  /-- § 10 Z 4: Betreuung oder Verpflegung der Arbeitnehmer, die arbeiten dürfen. -/
  | z4Versorgung (betreuteDuerfenArbeiten : Wertung)
  /-- § 10 Z 5: Beförderung der Arbeitnehmer, die in der Ruhe beschäftigt werden. -/
  | z5Befoerderung (fuerBeschaeftigte : Wertung)
  /-- § 10 Z 6: Lüften, Heizen, Kühlen der Arbeitsräume. -/
  | z6Klima
  /-- § 10 Z 7: Umbauarbeiten nur im Stillstand. -/
  | z7Umbau (technischNurImStillstand : Wertung) (schadenAusserhalb : Schaden)
  /-- § 10 Z 8: Internate und Heime, die auch dann betrieben werden. -/
  | z8Internat (auchDannBetrieben : Wertung)
  /-- § 10a: Reisebewegung. -/
  | reise (aufAuftragVoruebergehendAnderswo notwendig imInteresseDesArbeitnehmers : Wertung)
  /-- § 11: außergewöhnlicher Fall mit vorübergehenden, unaufschiebbaren Arbeiten. -/
  | notfall (aussergewoehnlich voruebergehendUnaufschiebbar : Wertung) (fall : Notfall)
  /-- § 12a: Ausnahme durch Kollektivvertrag. -/
  | kollektivvertrag (kvLaesstZu : Bool) (nachteilVerhindern beschaeftigungSichern : Wertung)
  /-- Verordnung nach §§ 12, 13 oder 14 (ARG-Verordnung, Landeshauptmann, öffentliches Interesse) oder Bescheid nach § 15, der die Arbeit
      erfasst. -/
  | zugelassen (durch : String) (erfasst : Wertung)
  deriving Repr

/-- § 10 und § 10a bis § 12a: Trägt der Grund? Die Voraussetzungen jeder Ziffer müssen zusammen vorliegen.
    @key p10/t1/satz1
    @key p10/z1
    @key p10/z2
    @key p10/z3
    @key p10/z4
    @key p10/z5
    @key p10/z6
    @key p10/z7
    @key p10/z8
    @key p10a/t1
    @key p11/abs1/satz1
    @key p11/abs1/z1
    @key p11/abs1/z2
    @key p12a/abs1 -/
def Grund.traegt : Grund → Wertung
  | .z1 a b c => .und a (.und b c)
  | .z2Bewachung | .z3Brandschutz | .z6Klima => .ja
  | .z4Versorgung w => w
  | .z5Befoerderung w => w
  | .z7Umbau t s => .und t (match s with | .nurUmsatzausfall => .nein | .sonstiger e => e)
  | .z8Internat w => w
  | .reise a n i => .und a (.oder n i)
  | .notfall a v f => .und a (.und v (match f with
      | .gefahr s => s
      | .schaden e u m => .und e (.und u m)))
  | .kollektivvertrag k n s => .und (.ofBool k) (.und n s)
  | .zugelassen _ w => w

/-- § 12 Abs 1 Z 1 bis 7: Muss eine Verordnung für diesen Zweck Ausnahmen zulassen?
    @key p12/abs1/satz1
    @key p12/abs1/z1
    @key p12/abs1/z2
    @key p12/abs1/z3
    @key p12/abs1/z4
    @key p12/abs1/z5
    @key p12/abs1/z6
    @key p12/abs1/z7 -/
def verordnungspflicht : Zweck12 → Wertung
  | .dringendeLebensbeduerfnisse w | .freizeitUndFremdenverkehr w | .verkehr w | .technologischUnunterbrochen w
  | .bergbauUnunterbrochen w => w
  | .misslingen g a => .und g (.nicht a)
  | .verderben g b => .und g b

/-- § 12 Abs 2 Satz 2 und § 13 Abs 2 Satz 2: Zusammenhängende Arbeiten sind zuzulassen, wenn sie unmittelbar zusammenhängen oder die
    erlaubten ohne sie nicht durchführbar sind, und nicht davor oder danach möglich sind.
    @key p12/abs2/satz2 -/
def zusammenhaengendeArbeit (unmittelbarerZusammenhang ohneNichtDurchfuehrbar vorOderNachMoeglich : Wertung) : Wertung :=
  .und (.oder unmittelbarerZusammenhang ohneNichtDurchfuehrbar) (.nicht vorOderNachMoeglich)

/-- § 14: Muss eine Verordnung Ausnahmen zulassen? Nur, wenn das öffentliche Interesse sie infolge besonders schwerwiegender Umstände erfordert.
    @key p14/t1 -/
def verordnungspflicht14 (oeffentlichesInteresse besondersSchwerwiegend : Wertung) : Wertung :=
  .und oeffentlichesInteresse besondersSchwerwiegend

/-- § 15 Abs 2 Z 1 bis 5: Anlass für eine Bergbau-Ausnahme. -/
inductive Bergbauanlass where
  | neuerrichtungOderVerfahrenAusTechnologischenGruenden
  | unterbrechungDurchAussergewoehnlicheEreignisse
  | witterungsfolgen
  | versorgungsengpass
  | rohstoffversorgung (unverzueglichNoetig : Wertung)
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und 2: Muss die Ministerin oder der Minister die Ausnahme zulassen? Ohne Antrag nicht; ohne Anhörung ist das Ergebnis `offen`, weil
    die Anhörung ein Verfahrensschritt der Behörde ist und dem Antrag nicht den Anspruch nimmt; bei Betrieben nur wegen
    Neuerrichtung, Änderung oder neuen Verfahrens aus den Gründen des § 12 Abs 1 Z 4, 6, 7, bei Bergbaubetrieben in den Fällen der Z 1 bis 5.
    @key p15/abs1
    @key p15/abs2/satz1
    @key p15/abs2/z1
    @key p15/abs2/z2
    @key p15/abs2/z3
    @key p15/abs2/z4
    @key p15/abs2/z5
    @key p15/abs2/s1 -/
def zulassungspflicht15 (antrag angehoert : Bool) (anlass : Sum (Wertung × Wertung) (Bergbauanlass × Wertung)) : Wertung :=
  .und (.und (.ofBool antrag) (if angehoert then .ja else .offen)) (match anlass with
    | .inl (neuOderNeuesVerfahren, gruendeZ467) => .und neuOderNeuesVerfahren gruendeZ467
    | .inr (bergbau, erforderlich) => match bergbau with
      | .rohstoffversorgung u => .und u erforderlich
      | _ => erforderlich)

/-! ## Die Beschäftigung in der Ruhezeit -/

/-- Irgendein Grund trägt. -/
def einerTraegt (gruende : List Grund) : Wertung := gruende.foldl (fun w g => .oder w g.traegt) .nein

/-- § 3 Abs 1 Satz 2 mit § 2 Abs 2 und §§ 10 bis 18: Darf in der Wochenend- oder Feiertagsruhe mit `beschaeftigt` Personen gearbeitet werden,
    wenn `notwendig` unumgänglich sind? `weitereAusgeschlossen`: Auch Verordnungen, Kollektivverträge und die §§ 16 bis 18 erlauben die Arbeit
    nicht. Mehr Personen als notwendig decken die Gründe nicht.
    @key p3/abs1/satz2 -/
def beschaeftigungInRuhe (gruende : List Grund) (weitereAusgeschlossen : Bool) (beschaeftigt notwendig : Nat) : Wertung :=
  if ARG.ArbeitsruheGeltung1.zahlGedeckt beschaeftigt notwendig then
    match einerTraegt gruende with
    | .nein => if weitereAusgeschlossen then .nein else .offen
    | w => w
  else .nein

/-! ## § 11: Anzeige und Bereitschaft -/

/-- Tag, ab dem die Fristen von zehn Tagen gelten (§ 33a Abs 25). -/
def zehnTageAb : Datum := ⟨2017, 8, 1⟩

/-- Die Anzeigefrist nach Beginn oder Wegfall in Tagen: zehn, für Ereignisse vor dem 1. August 2017 vier. -/
def anzeigeTage (ereignis : Datum) : Nat := if Datum.lt ereignis zehnTageAb then 4 else 10

/-- § 11 Abs 2 Satz 1 und Abs 4 Satz 2: Ist die Anzeige am Tag `anzeige` rechtzeitig? `ereignis`: Beginn der Arbeiten (Abs 2) oder Wegfall der
    Gründe (Abs 4). Ein Ende an einem freien Tag verschiebt sich nach § 33 AVG und Art 5 EuFrÜb; wo beide auseinandergehen, ist das Ergebnis
    offen. Vor 2000 rechnet das Modell keine Frist.
    @key p11/abs2/satz1
    @key p11/abs4/satz2 -/
def anzeigeRechtzeitig (ereignis anzeige : Datum) : Wertung :=
  if ereignis.jahr < 2000 || anzeige.jahr < 2000 then .offen
  else rechtzeitigAvgOderArt5 (ereignis.plusTage (anzeigeTage ereignis)) anzeige

/-- § 11 Abs 2 Satz 2 und Abs 4 Satz 1: Die Anzeige ist schriftlich und nennt Gründe und Zahl der Arbeitnehmer.
    @key p11/abs2/satz2 -/
def anzeigeVollstaendig (schriftlich nenntGruende nenntZahl : Bool) : Bool := schriftlich && nenntGruende && nenntZahl

/-- § 11 Abs 4 Satz 1: Bereitschaftsdienste (nicht Rufbereitschaft) sind vorher schriftlich anzuzeigen, mit Gründen und Zahl. Am Tag des Beginns
    hängt das an der Uhrzeit, die das Modell nicht kennt (`offen`).
    @key p11/abs4/satz1 -/
def bereitschaftsdienstAnzeigeOk (beginn anzeige : Datum) (schriftlich nenntGruende nenntZahl : Bool) : Wertung :=
  .und (.ofBool (anzeigeVollstaendig schriftlich nenntGruende nenntZahl))
    (if Datum.lt anzeige beginn then .ja else if anzeige.toTag = beginn.toTag then .offen else .nein)

/-! ## Sätze -/

/-- Befund (§ 10 Z 1): Die beiden Bedingungen müssen beide vorliegen; fehlt eine, trägt Z 1 nicht. -/
theorem arg_z1_braucht_beides :
    Grund.traegt (.z1 .ja .ja .ja) = .ja ∧ Grund.traegt (.z1 .ja .nein .ja) = .nein ∧ Grund.traegt (.z1 .ja .ja .nein) = .nein ∧
    Grund.traegt (.z1 .nein .ja .ja) = .nein ∧ Grund.traegt (.z1 .ja .offen .ja) = .offen ∧ Grund.traegt (.z1 .ja .offen .nein) = .nein := by
  decide

/-- Befund (§ 10 Z 7, VwGH 96/11/0098): Umsatzausfall allein reicht nicht; ein erheblicher anderer Schaden trägt zusammen mit der technischen
    Notwendigkeit des Stillstands. -/
theorem arg_z7_umsatzausfall (t : Wertung) :
    Grund.traegt (.z7Umbau t .nurUmsatzausfall) = .nein ∧ Grund.traegt (.z7Umbau .ja (.sonstiger .ja)) = .ja ∧
    Grund.traegt (.z7Umbau .nein (.sonstiger .ja)) = .nein := by
  refine ⟨by cases t <;> rfl, rfl, rfl⟩

/-- Befund (§§ 10 bis 11): Beide Alternativen der Reise und des Notfalls, und die Voraussetzungen des Kollektivvertrags nebeneinander. -/
theorem arg_gruende_beispiele :
    Grund.traegt (.reise .ja .ja .nein) = .ja ∧ Grund.traegt (.reise .ja .nein .ja) = .ja ∧ Grund.traegt (.reise .ja .nein .nein) = .nein ∧
    Grund.traegt (.reise .nein .ja .ja) = .nein ∧ Grund.traegt (.notfall .ja .ja (.gefahr .ja)) = .ja ∧
    Grund.traegt (.notfall .ja .ja (.schaden .ja .ja .ja)) = .ja ∧ Grund.traegt (.notfall .ja .ja (.schaden .ja .nein .ja)) = .nein ∧
    Grund.traegt (.notfall .ja .ja (.schaden .ja .ja .nein)) = .nein ∧ Grund.traegt (.notfall .nein .ja (.gefahr .ja)) = .nein ∧
    Grund.traegt (.notfall .ja .nein (.gefahr .ja)) = .nein ∧ Grund.traegt (.kollektivvertrag true .ja .ja) = .ja ∧
    Grund.traegt (.kollektivvertrag true .ja .nein) = .nein ∧ Grund.traegt (.kollektivvertrag false .ja .ja) = .nein ∧
    Grund.traegt (.z4Versorgung .nein) = .nein ∧ Grund.traegt (.z8Internat .ja) = .ja ∧ Grund.traegt .z2Bewachung = .ja ∧
    Grund.traegt .z3Brandschutz = .ja ∧ Grund.traegt .z6Klima = .ja ∧ Grund.traegt (.z5Befoerderung .ja) = .ja := by
  decide

/-- Befund (§§ 12, 14, 15): Zwecke des § 12, das öffentliche Interesse des § 14 und die Voraussetzungen des § 15. -/
theorem arg_verordnungen :
    verordnungspflicht (.verkehr .ja) = .ja ∧ verordnungspflicht (.misslingen .ja .nein) = .ja ∧
    verordnungspflicht (.misslingen .ja .ja) = .nein ∧ verordnungspflicht (.verderben .ja .nein) = .nein ∧
    verordnungspflicht (.verderben .ja .ja) = .ja ∧ verordnungspflicht14 .ja .nein = .nein ∧ verordnungspflicht14 .ja .ja = .ja ∧
    zulassungspflicht15 true true (.inl (.ja, .ja)) = .ja ∧ zulassungspflicht15 false true (.inl (.ja, .ja)) = .nein ∧
    zulassungspflicht15 true false (.inl (.ja, .ja)) = .offen ∧ zulassungspflicht15 true false (.inl (.ja, .nein)) = .nein ∧
    zulassungspflicht15 false false (.inl (.ja, .ja)) = .nein ∧ zulassungspflicht15 true true (.inl (.ja, .nein)) = .nein ∧
    zulassungspflicht15 true true (.inr (.witterungsfolgen, .ja)) = .ja ∧
    zulassungspflicht15 true true (.inr (.rohstoffversorgung .nein, .ja)) = .nein ∧
    zulassungspflicht15 true true (.inr (.versorgungsengpass, .nein)) = .nein ∧
    zusammenhaengendeArbeit .ja .nein .nein = .ja ∧ zusammenhaengendeArbeit .nein .ja .nein = .ja ∧
    zusammenhaengendeArbeit .nein .nein .nein = .nein ∧ zusammenhaengendeArbeit .ja .ja .ja = .nein := by
  decide

/-- Befund (§ 10 mit ‚nur‘, §§ 11 bis 18): Ohne tragenden Grund ist das Ergebnis erst dann `nein`, wenn auch die weiteren Ausnahmen
    ausgeschlossen sind; ein tragender Grund genügt neben anderen, die nicht tragen. -/
theorem arg_ohne_grund_offen :
    beschaeftigungInRuhe [] false 1 1 = .offen ∧ beschaeftigungInRuhe [] true 1 1 = .nein ∧
    beschaeftigungInRuhe [.z1 .ja .nein .ja] false 1 1 = .offen ∧ beschaeftigungInRuhe [.z1 .ja .nein .ja] true 1 1 = .nein ∧
    beschaeftigungInRuhe [.z1 .ja .nein .ja, .z3Brandschutz] true 1 1 = .ja ∧
    beschaeftigungInRuhe [.z7Umbau .offen (.sonstiger .ja)] true 1 1 = .offen := by
  decide

/-- Befund (§ 2 Abs 2): Zu viele Beschäftigte sind durch keinen Grund gedeckt. -/
theorem arg_zahl_vor_grund (g : List Grund) (a : Bool) (n : Nat) : beschaeftigungInRuhe g a (n + 1) n = .nein := by
  have h : ARG.ArbeitsruheGeltung1.zahlGedeckt (n + 1) n = false := by simp [ARG.ArbeitsruheGeltung1.zahlGedeckt]
  simp [beschaeftigungInRuhe, h]

/-- Befund (§ 11 Abs 2): Zehn Tage nach Beginn, Grenzfälle beidseitig: Beginn Montag 7. 9. 2026, Ende Donnerstag 17. 9. Beginn Mittwoch
    2. 9., der zehnte Tag ist Samstag 12. 9.: noch am Montag 14. rechtzeitig, am Dienstag nicht. Vor dem 1. 8. 2017 gelten vier Tage. -/
theorem arg_anzeige_frist :
    anzeigeRechtzeitig ⟨2026, 9, 7⟩ ⟨2026, 9, 17⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 9, 7⟩ ⟨2026, 9, 18⟩ = .nein ∧
    anzeigeRechtzeitig ⟨2026, 9, 2⟩ ⟨2026, 9, 12⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 9, 2⟩ ⟨2026, 9, 14⟩ = .ja ∧
    anzeigeRechtzeitig ⟨2026, 9, 2⟩ ⟨2026, 9, 15⟩ = .nein ∧ anzeigeRechtzeitig ⟨2016, 9, 5⟩ ⟨2016, 9, 9⟩ = .ja ∧
    anzeigeRechtzeitig ⟨2016, 9, 5⟩ ⟨2016, 9, 12⟩ = .nein ∧ anzeigeRechtzeitig ⟨1999, 9, 5⟩ ⟨1999, 9, 9⟩ = .offen ∧
    anzeigeTage ⟨2017, 7, 31⟩ = 4 ∧ anzeigeTage ⟨2017, 8, 1⟩ = 10 := by
  decide +kernel

/-- Befund (§ 11 Abs 2 und 4): Inhalt und Zeitpunkt der Anzeigen. -/
theorem arg_anzeige_inhalt :
    anzeigeVollstaendig true true true = true ∧ anzeigeVollstaendig false true true = false ∧
    anzeigeVollstaendig true false true = false ∧ anzeigeVollstaendig true true false = false ∧
    bereitschaftsdienstAnzeigeOk ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ true true true = .ja ∧
    bereitschaftsdienstAnzeigeOk ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true true true = .offen ∧
    bereitschaftsdienstAnzeigeOk ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ true true true = .nein ∧
    bereitschaftsdienstAnzeigeOk ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ false true true = .nein := by
  decide +kernel

/-- Befund (§ 11 Abs 2): Vor dem Jahr 2000 rechnet das Modell keine Frist, gleich welche der beiden Daten davor liegt. -/
theorem arg_anzeige_vor_2000 :
    anzeigeRechtzeitig ⟨1999, 12, 31⟩ ⟨2000, 1, 3⟩ = .offen ∧ anzeigeRechtzeitig ⟨2000, 1, 3⟩ ⟨1999, 12, 31⟩ = .offen ∧
    anzeigeRechtzeitig ⟨2000, 3, 6⟩ ⟨2000, 3, 7⟩ = .ja := by
  decide +kernel

end AustrianLawLean.ARG.SonntagsarbeitGruende10
