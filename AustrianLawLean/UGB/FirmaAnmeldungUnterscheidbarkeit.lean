import AustrianLawLean.UGB.FirmenbuchVerlegungPublizitaet
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Firma: Anmeldung, Unterscheidbarkeit, Änderung und Beendigung, Insolvenz (§§ 28 bis 31 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 28 (`NOR40069797`), § 29 (`NOR40069798`), § 30 (`NOR40069799`), § 31 (`NOR40233271`).

Zitate:
* **§ 28 UGB:**
  * § 28 Satz 1: „Die Anmeldung zum Firmenbuch erfolgt bei dem Gericht, in dessen Sprengel sich der Sitz des Unternehmens befindet.“
  * § 28 Satz 2: „Der Unternehmer hat in der Anmeldung die in § 3 Z 2 bis 4, 5, 8 und 16, gegebenenfalls auch die in § 3 Z 6, 9, 11 und 15 und § 4 Z 2 und 3 FBG genannten Tatsachen anzugeben und seine Namensunterschrift zur Aufbewahrung bei Gericht zu zeichnen.“
* **§ 29 UGB:**
  * § 29 Abs 1: „Jede neue Firma muß sich von allen an demselben Orte oder in derselben Gemeinde bereits bestehenden und in das Firmenbuch eingetragenen Firmen deutlich unterscheiden.“
  * § 29 Abs 2: „Hat ein Unternehmer mit einem bereits eingetragenen Unternehmer die gleichen Vornamen und den gleichen Familiennamen und will auch er sich dieser Namen als seiner Firma bedienen, so muß er der Firma einen Zusatz beifügen, durch den sie sich von der bereits eingetragenen Firma deutlich unterscheidet.“
  * § 29 Abs 3: „Besteht an dem Orte oder in der Gemeinde, wo eine Zweigniederlassung errichtet wird, bereits eine gleiche eingetragene Firma, so muß der Firma für die Zweigniederlassung ein der Vorschrift des Abs. 2 entsprechender Zusatz beigefügt werden.“
* **§ 30 UGB:**
  * § 30 Abs 1: „Eine Änderung der Firma oder ihrer Inhaber sowie die Verlegung des Sitzes an einen anderen Ort sind nach den Vorschriften des § 28 zur Eintragung in das Firmenbuch anzumelden.“
  * § 30 Abs 2 Satz 1: „Das gleiche gilt, wenn die Firma erlischt.“
  * § 30 Abs 2 Satz 2: „Kann die Anmeldung des Erlöschens einer eingetragenen Firma durch die hierzu Verpflichteten nicht auf dem in § 24 FBG bezeichneten Wege innerhalb von zwei Monaten ab Rechtskraft der Verhängung der Zwangsstrafe herbeigeführt werden, so hat das Gericht das Erlöschen von Amts wegen einzutragen.“
* **§ 31 UGB:**
  * § 31 Abs 1 Satz 1: „Die Insolvenzgesetze bestimmen, inwieweit im Insolvenzverfahren ergangene Entscheidungen einzutragen sind.“
  * § 31 Abs 1 Satz 2: „§ 10 und § 15 sind nicht anzuwenden.“
  * § 31 Abs 2: „Für die Zwangsverwaltung gilt § 342 EO.“
  * § 31 Abs 3 Satz 1: „Die nach Abs. 1 und 2 einzutragenden Personen haben ihre Unterschrift persönlich zur Aufbewahrung bei Gericht zu zeichnen oder die Zeichnung in beglaubigter Form einzureichen.“
  * § 31 Abs 3 Satz 2: „Wird eine allgemeine Zeichnung der Unterschrift in beglaubigter Form in die Urkundensammlung des Firmenbuchs oder ein anderes Urkundenarchiv nach §§ 91c und 91d GOG eingestellt, so reicht der Hinweis auf diese Zeichnung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 28 (1 Treffer), § 29 (4 Treffer), § 30 (5 Treffer), § 31 (2 Treffer). Nicht abgefragt: VwGH und VfGH. Gelesen und eingeordnet:
* § 29, OGH **RS0061657** (`ECLI:AT:OGH0002:1990:RS0061657`, 6Ob10/90; 6Ob139/11a; 6Ob102/16t; 2016-05-30): »Es hat demnach die ihm mitgeteilte Firma mit den am selben Ort bzw in derselben Gemeinde bereits in das Handelsregister eingetragenen Firmen zu vergleichen.« Das Gericht des neuen Sitzes prüft bei einer Sitzverlegung die Unterscheidbarkeit; das entspricht § 13 Abs 2 Satz 1 (`sitzverlegung_prueft_unterscheidbarkeit`).
* § 29, OGH **RS0061820** (`ECLI:AT:OGH0002:1978:RS0061820`, 6Ob9/78; 4Ob377/81; 6Ob21/87; 6Ob2/89; 6Ob10/90; 6Ob139/11a; 6Ob186/15v; 6Ob102/16t; 2016-05-30): »An die Unterscheidbarkeit der Firmen, die § 30 HGB ohne Rücksicht darauf verlangt, ob deren Unternehmensgegenstände gleich oder verschieden sind, sind bei (teilweise) gleichen Unternehmensgegenständen besonders strenge Anforderungen zu stellen« Der Rechtssatz zitiert die Vorgängervorschrift § 30 HGB und verschärft den Maßstab der Wertung; das Modell führt die Wertung als Eingabe (`BestehendeFirma.deutlichUnterschieden`) und rechnet den Maßstab nicht.
* § 29, OGH **RS0061851** (`ECLI:AT:OGH0002:1971:RS0061851`, 1Ob315/71; 6Ob5/78; 6Ob19/79; 6Ob21/87; 6Ob10/90; 6Ob139/05t; 6Ob139/11a; 2011-09-14): »Bei Prüfung, ob sich eine neu in das Handelsregister einzutragende Firma von einer bereits eingetragenen deutlich unterscheidet, kommt es darauf an, wie die Firma im alltäglichen Geschäftsleben gebraucht zu werden pflegt.« Maßstab der Wertung (Aufrufer); nicht modelliert.
* § 29 und § 30, OLG **RG0000057** (`ECLI:AT:OLG0639:2008:RG0000057`, 4R135/08t; 2008-10-22): Einzelfall zur Verwechslungsgefahr („Holding“ und „Partner“ bezeichnen nicht den Unternehmensgegenstand); keine allgemeine Rechenregel, nicht wörtlich übernommen.
* § 30, OGH **RS0128765** (`ECLI:AT:OGH0002:2007:RS0128765`, 6Ob146/06y; 2007-09-13): »Im Fall des Erlöschens der ausländischen Gesellschaft (des ausländischen Rechtsträgers) in ihrem (seinem) Sitzstaat ist § 30 Abs 2 UGB jedenfalls dann nicht anwendbar, wenn mit der Beendigung der Gesellschaft - wie im vorliegenden Fall - auch die Funktion der zur Vertretung der Gesellschaft berufenen Organe endet.« Siehe Spannungen.
* § 30, OLG **RW0001075** (`ECLI:AT:OLG0009:2024:RW0001075`, 6R107/24k; 6R220/24b; 2024-08-28): »Die in § 30 UGB angeordneten Anmeldungen können durch Zwangsstrafen erzwungen werden (§ 24 FBG).« Das ist der in § 30 Abs 2 Satz 2 genannte Weg; das Modell führt ihn als Tatsache (`erzwingungUnmoeglich`). Der Satz zum Fehlen der Gewerbeberechtigung als Indiz für das Erlöschen ist nicht modelliert.
* § 31, OGH **RS0131620** (`ECLI:AT:OGH0002:2017:RS0131620`, 6Ob60/17t; 2017-05-29): »Einschlägige Norm für das Insolvenzverfahren ist § 77a IO mit den dort taxativ aufgezählten Eintragungen.« Wie das Modell: Die Zeichnungspflicht trifft nur die nach Abs 1 und 2 einzutragenden Personen (`unterschriftGenuegt`).
* Gestrichen: § 28, OGH **RS0124999** (Einzelprokura an kollektiv vertretungsbefugtes Organ; betrifft die Prokura, siehe `ProkuraErteilungUmfang`); § 30, OGH **RS0060128** (Nachtragsliquidation: Vermögen) und **RS0059042** (FGG-Verfahren zur Löschung einer unzulässigen Firma): berühren § 30 UGB nicht und sind nicht wörtlich übernommen.

## Spannungen

### § 30 Abs 2 UGB gilt nicht beim Erlöschen einer ausländischen Gesellschaft in ihrem Sitzstaat, wenn auch die Organe enden, obwohl der Wortlaut nur auf das Erlöschen abstellt
**Art:** Einschränkung

**Wortlaut:** § 30 Abs 2 Satz 2 UGB (NOR40069799): „Kann die Anmeldung des Erlöschens einer eingetragenen Firma durch die hierzu Verpflichteten nicht auf dem in § 24 FBG bezeichneten Wege innerhalb von zwei Monaten ab Rechtskraft der Verhängung der Zwangsstrafe herbeigeführt werden, so hat das Gericht das Erlöschen von Amts wegen einzutragen.“

**Rechtsprechung:** OGH RS0128765 (6Ob146/06y, 2007-09-13): »Im Fall des Erlöschens der ausländischen Gesellschaft (des ausländischen Rechtsträgers) in ihrem (seinem) Sitzstaat ist § 30 Abs 2 UGB jedenfalls dann nicht anwendbar, wenn mit der Beendigung der Gesellschaft - wie im vorliegenden Fall - auch die Funktion der zur Vertretung der Gesellschaft berufenen Organe endet.«

**Modell:** `amtswegigesErloeschen` folgt der Rechtsprechung: Ein Rechtsträger, der im Sitzstaat erloschen ist und dessen Organe mit dem Erlöschen enden (`ausland`), löst keinen Auftrag nach Satz 2 aus (`rechtsprechung_nimmt_ausland_aus`); der Wortlaut kennt diese Ausnahme nicht. Der Rechtssatz sagt jedenfalls dann nicht anwendbar; für andere Auslandsfälle (etwa Organe bestehen nach dem Erlöschen fort) entscheidet er nichts, das Modell gibt dort höchstens `offen` (Eingabe `ausland = .offen`), nicht den Auftrag nach dem Wortlaut.

**Wortlautfragen (ohne Rechtsprechung):**
* § 30 Abs 2 Satz 2 nennt die Frist („innerhalb von zwei Monaten ab Rechtskraft der Verhängung der Zwangsstrafe“) ohne Regel für ein Ende an einem freien Tag. Das Modell rechnet das rechnerische Ende (zwei Monate nach dem Tag der Rechtskraft, Datum.plusMonate) und das nach `Fristende.Regel.zivilrecht` verschobene und gibt dazwischen `offen` (`amtswegigesErloeschen`, `erloeschen_fristgrenzen`). Ob die Frist des Firmenbuchverfahrens nach Außerstreitrecht zu rechnen ist (`AußStrG` nicht gelesen), bleibt offen; weil sie eine Frist des Gerichts ist und keine privatrechtliche Handlungsfrist mit gesicherter Verschiebung (OGH 1 Ob 55/13i, RS0017550), bleiben die zwei Lesarten.
* § 29 Abs 2 nennt den Ort nicht; ob der Ortsbezug des Abs 1 (derselbe Ort oder dieselbe Gemeinde) auch hier gilt, sagt der Wortlaut nicht. Das Modell gibt keinen Ortsparameter vor: `zusatzErforderlichGleicheNamen` verlangt den Zusatz bei gleichen Namen und Benutzung als Firma ohne Ortsbeschränkung (`paragraph29_unterscheidbarkeit_beispiele`); die Einschränkung auf denselben Ort wäre eine Lesart.
* § 29 Abs 1 verlangt „deutlich“ unterscheidbar; was deutlich ist, ist eine Wertung (`neueFirmaUnterscheidbar`).
* § 28 Satz 2 verweist auf Ziffern des § 3 und § 4 FBG; das FBG ist nicht gelesen, die Ziffern sind nur Nummern (`anzugebendeTatsachen`).

## Befunde

* **Anmeldung (§ 28; `paragraph28_anmeldung_beispiele`):** Zuständig ist das Gericht des Sitzes; in der Anmeldung sind die Pflichtangaben und je nach Zutreffen die bedingten Angaben zu machen, die Namensunterschrift ist zu zeichnen.
* **Unterscheidbarkeit (§ 29; `paragraph29_unterscheidbarkeit_beispiele`, `sitzverlegung_prueft_unterscheidbarkeit`):** Nur Firmen am selben Ort oder in derselben Gemeinde zählen; ein feststehender Mangel schlägt Offenes (Kleene-Und); bei gleichem Namen ist ein unterscheidender Zusatz nötig (`paragraph29_zusatz_beispiele`), ebenso bei der Zweigniederlassung.
* **Änderung und Beendigung (§ 30; `paragraph30_aenderung_beispiele`, `erloeschen_fristgrenzen`, `rechtsprechung_nimmt_ausland_aus`):** Änderung der Firma, der Inhaber, Sitzverlegung und Erlöschen sind anzumelden; das Gericht trägt das Erlöschen von Amts wegen erst nach der Frist ein, und nur wenn die Anmeldung auf dem Zwangsstrafenweg nicht erreicht werden konnte.
* **Insolvenz (§ 31; `paragraph31_insolvenz_beispiele`, `paragraph31_unterschrift_beispiele`):** Bei Insolvenzeintragungen sind § 10 und § 15 nicht anzuwenden; die Zeichnung der Unterschrift ist persönlich oder beglaubigt (oder durch Hinweis auf eine hinterlegte beglaubigte Zeichnung) nachzuweisen.

**Annahmen:**
* Die Ziffern des FBG sind Nummern; ihr Inhalt ist nicht gelesen. Das „gegebenenfalls“ des § 28 Satz 2 wird als wenn die Tatsache zutrifft gelesen (Eingabe `zutreffend`).
* Tage nach `Grundlagen.Datum.toTag`; Kalender des Aufrufers.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, nach der Überarbeitung nach dem Review, dieses Modul): 94 Mutanten, 91 gültig, 89 getötet, 2 überlebt, 3 ungültig (Fehler in einer Definition).
* Die Listen `pflichtangaben` und `bedingteAngaben` (früher 39 Überlebende) hält jetzt `anmeldung_ziffern_wortlaut` fest; alle Zahlen- und Streichmutanten sind getötet. Der Inhalt der FBG-Ziffern ist weiter nicht gelesen.
* Überlebende (2): `anmeldungBeimSitzgericht` mit vertauschten Argumenten (Gleichheit ist symmetrisch) und `neueFirmaUnterscheidbar` mit vertauschten Argumenten von `Wertung.und` im Fold: gleichwertige Mutanten.
* Handmutant für `anmeldungBeimSitzgericht` (Ergebnis immer `true`): GETÖTET durch `paragraph28_anmeldung_beispiele`; die Definition delegiert an `richtigesGerichtFuerAnmeldung` (§ 13) und doppelt sie nicht mehr. Handmutanten für den Auslandsfall von `amtswegigesErloeschen` sind durch `rechtsprechung_nimmt_ausland_aus` getötet (die Mutanten des Werkzeugs töten sie).

## Nicht modelliert

* @nicht-modelliert p29/abs4: aufgehoben (BGBl. I Nr. 120/2005), kein Text.
* @nicht-modelliert p31/abs1/satz1: Verweisnorm auf die Insolvenzgesetze (§ 77a IO, nicht gelesen); welche Entscheidungen einzutragen sind, steht dort.
* @nicht-modelliert p31/abs2: Verweisnorm auf § 342 EO (Zwangsverwaltung). Die Eintragung im Firmenbuch nach § 342 Abs 2 EO rechnet `EO.Unternehmen341.firmenbuch342`; dieses Modul ruft sie nicht auf.
* Der Maßstab der „deutlichen“ Unterscheidung (Rechtssätze `RS0061820`, `RS0061851`) und das Vorgehen bei Verwechslungsgefahr (Beanstandung der Anmeldung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28 bis 31 UGB (Anmeldung, Unterscheidbarkeit der Firma, Anmeldepflicht, amtswegiges Erlöschen, Zeichnung), OGH-Rechtsprechung | `paragraph28_anmeldung_beispiele`, `paragraph29_unterscheidbarkeit_beispiele`, `paragraph29_zusatz_beispiele`, `sitzverlegung_prueft_unterscheidbarkeit`, `paragraph30_aenderung_beispiele`, `erloeschen_fristgrenzen`

namespace AustrianLawLean.UGB.FirmaAnmeldungUnterscheidbarkeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)
open AustrianLawLean.UGB.FirmenbuchFuehrung (endeBeiderLesarten)

/-! ## § 28: Anmeldung -/

/-- § 28 Satz 1: Die Anmeldung erfolgt bei dem Gericht, in dessen Sprengel sich der Sitz des Unternehmens befindet (`sitzgericht`); `gewaehlt` ist das Gericht der Anmeldung.
    @key p28/t1/satz1 -/
def anmeldungBeimSitzgericht (sitzgericht gewaehlt : Nat) : Bool := FirmenbuchVerlegungPublizitaet.richtigesGerichtFuerAnmeldung sitzgericht gewaehlt

/-- Eine Angabe nach dem FBG: Paragraph und Ziffer (§ 3 Z …, § 4 Z …). -/
structure FbgAngabe where
  paragraph : Nat
  ziffer : Nat
  deriving DecidableEq, Repr

/-- § 28 Satz 2: Die Pflichtangaben sind die Tatsachen nach § 3 Z 2 bis 4, 5, 8 und 16 FBG. -/
def pflichtangaben : List FbgAngabe :=
  [⟨3, 2⟩, ⟨3, 3⟩, ⟨3, 4⟩, ⟨3, 5⟩, ⟨3, 8⟩, ⟨3, 16⟩]

/-- § 28 Satz 2: Gegebenenfalls (wenn sie zutreffen) sind auch die Tatsachen nach § 3 Z 6, 9, 11 und 15 und § 4 Z 2 und 3 FBG anzugeben. -/
def bedingteAngaben : List FbgAngabe :=
  [⟨3, 6⟩, ⟨3, 9⟩, ⟨3, 11⟩, ⟨3, 15⟩, ⟨4, 2⟩, ⟨4, 3⟩]

/-- § 28 Satz 2: Die in der Anmeldung anzugebenden Tatsachen: alle Pflichtangaben und von den bedingten diejenigen, die zutreffen (`zutreffend`). Die Namensunterschrift ist zusätzlich zur
    Aufbewahrung bei Gericht zu zeichnen (nicht in der Liste).
    @key p28/t1/satz2 -/
def anzugebendeTatsachen (zutreffend : FbgAngabe → Bool) : List FbgAngabe :=
  pflichtangaben ++ bedingteAngaben.filter zutreffend

/-! ## § 29: Unterscheidbarkeit -/

/-- Eine bereits eingetragene Firma, mit der die neue Firma verglichen wird. -/
structure BestehendeFirma where
  /-- Sie besteht an demselben Orte oder in derselben Gemeinde (§ 29 Abs 1). -/
  amSelbenOrtOderGemeinde : Bool
  /-- Unterscheidet sich die neue Firma von ihr deutlich? (Wertung des Aufrufers.) -/
  deutlichUnterschieden : Wertung := .offen

/-- § 29 Abs 1: Jede neue Firma muss sich von allen am selben Orte oder in derselben Gemeinde bereits eingetragenen Firmen deutlich unterscheiden (Kleene-Und über diese Firmen; Firmen an anderen
    Orten zählen nicht; ohne Firma am Ort ist das Ergebnis `ja`).
    @key p29/abs1 -/
def neueFirmaUnterscheidbar (bestehende : List BestehendeFirma) : Wertung :=
  (bestehende.filter (·.amSelbenOrtOderGemeinde)).foldl (fun acc f => Wertung.und acc f.deutlichUnterschieden) .ja

/-- § 29 Abs 2: Hat ein Unternehmer mit einem bereits eingetragenen Unternehmer die gleichen Vornamen und den gleichen Familiennamen und will auch er sich dieser Namen als Firma bedienen, muss er einen
    Zusatz beifügen, durch den sich die Firma deutlich unterscheidet. `true`: Zusatz erforderlich.
    @key p29/abs2 -/
def zusatzErforderlichGleicheNamen (gleicheVornamenUndFamiliennamen willNamenAlsFirmaBenutzen : Bool) : Bool :=
  gleicheVornamenUndFamiliennamen && willNamenAlsFirmaBenutzen

/-- § 29 Abs 3: Besteht an dem Orte oder in der Gemeinde einer Zweigniederlassung bereits eine gleiche eingetragene Firma, muss der Firma für die Zweigniederlassung ein Zusatz wie nach Abs 2 beigefügt
    werden. `true`: Zusatz erforderlich.
    @key p29/abs3 -/
def zusatzErforderlichZweigniederlassung (gleicheFirmaAmOrt : Bool) : Bool := gleicheFirmaAmOrt

/-! ## § 30: Änderung der Firma, Unternehmensbeendigung -/

/-- Ereignisse, die nach § 30 anzumelden sind. -/
inductive Ereignis where
  /-- Änderung der Firma (Abs 1). -/
  | firmenaenderung
  /-- Änderung der Inhaber der Firma (Abs 1). -/
  | inhaberwechsel
  /-- Verlegung des Sitzes an einen anderen Ort (Abs 1). -/
  | sitzverlegungAnAnderenOrt
  /-- Erlöschen der Firma (Abs 2 Satz 1). -/
  | erloeschen
  /-- Jedes andere Ereignis. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 30 Abs 1 und Abs 2 Satz 1: Änderung der Firma oder der Inhaber, Verlegung des Sitzes an einen anderen Ort und Erlöschen der Firma sind nach den Vorschriften des § 28 zur Eintragung anzumelden
    (`some true`); für andere Ereignisse sagt § 30 nichts (`none`).
    @key p30/abs1
    @key p30/abs2/satz1 -/
def anmeldepflicht : Ereignis → Option Bool
  | .sonstiges => none
  | _ => some true

/-- Ergebnis zu § 30 Abs 2 Satz 2. -/
inductive Amtswegig where
  /-- Das Gericht hat das Erlöschen von Amts wegen einzutragen. -/
  | einzutragen
  /-- Satz 2 verpflichtet das Gericht (noch) nicht. -/
  | keinAuftragNachSatz2
  /-- Die Lesarten zum Fristende gehen auseinander. -/
  | offen
  deriving DecidableEq, Repr

/-- § 30 Abs 2 Satz 2: Kann die Anmeldung des Erlöschens durch die Verpflichteten auf dem Zwangsstrafenweg (§ 24 FBG) nicht innerhalb von zwei Monaten ab Rechtskraft der Verhängung der Zwangsstrafe
    herbeigeführt werden, hat das Gericht das Erlöschen von Amts wegen einzutragen. `erzwingungUnmoeglich`: Sie ist auf diesem Weg nicht herbeigeführt worden; `rechtskraft`: Rechtskraft der Verhängung;
    `heute`: der betrachtete Tag. Die Frist ist abgelaufen, wenn `heute` nach dem Ende liegt (`ja` nach dem spätesten Ende, `nein` bis zum rechnerischen, dazwischen `offen`). `ausland`: Liegt der Fall vor, den
    `RS0128765` „jedenfalls“ ausnimmt (im Sitzstaat erloschener ausländischer Rechtsträger, dessen Organe mit enden)? `ja`: Satz 2 ist nicht anwendbar; `nein`: es ist kein Auslandsfall; `offen`: ein Auslandsfall, den der
    Rechtssatz nicht entscheidet (etwa Organe bestehen fort): dann kein sicherer Auftrag, höchstens `offen`.
    @key p30/abs2/satz2 -/
def amtswegigesErloeschen (k : Fristkalender) (erzwingungUnmoeglich : Bool) (ausland : Wertung) (rechtskraft heute : Datum) : Amtswegig :=
  if !erzwingungUnmoeglich || ausland = .ja then .keinAuftragNachSatz2
  else
    match Wertung.nicht ((endeBeiderLesarten Regel.zivilrecht k (Datum.plusMonate rechtskraft 2).toTag).rechtzeitig heute.toTag) with
    | .ja => if ausland = .offen then .offen else .einzutragen
    | .nein => .keinAuftragNachSatz2
    | .offen => .offen

/-! ## § 31: Insolvenzverfahren -/

/-- Ob die §§ 10 und 15 anzuwenden sind. -/
inductive Anwendbarkeit where
  /-- § 31 Abs 1 Satz 2: nicht anzuwenden. -/
  | nichtAnzuwenden
  /-- § 31 sagt dazu nichts. -/
  | keineAussage
  deriving DecidableEq, Repr

/-- § 31 Abs 1 Satz 2: Auf Entscheidungen im Insolvenzverfahren sind § 10 (Veröffentlichungen) und § 15 (Publizität) nicht anzuwenden; für andere Eintragungen sagt § 31 nichts.
    @key p31/abs1/satz2 -/
def paragraphen10Und15 (insolvenzEintragung : Bool) : Anwendbarkeit :=
  if insolvenzEintragung then .nichtAnzuwenden else .keineAussage

/-- Wie die Unterschrift gezeichnet wird. -/
inductive Zeichnung where
  /-- Persönlich zur Aufbewahrung bei Gericht (Abs 3 Satz 1). -/
  | persoenlich
  /-- Die Zeichnung in beglaubigter Form eingereicht (Abs 3 Satz 1). -/
  | beglaubigtEingereicht
  /-- Hinweis auf eine allgemeine beglaubigte Zeichnung, die in die Urkundensammlung oder ein Urkundenarchiv (§§ 91c, 91d GOG) eingestellt ist (Abs 3 Satz 2). -/
  | hinweisAufAllgemeineBeglaubigte
  /-- Jede andere Art (etwa unbeglaubigte Zeichnung). -/
  | andere
  deriving DecidableEq, Repr

/-- § 31 Abs 3: Die nach Abs 1 und 2 einzutragenden Personen haben ihre Unterschrift persönlich zu zeichnen oder die Zeichnung in beglaubigter Form einzureichen; bei einer eingestellten
    allgemeinen beglaubigten Zeichnung reicht der Hinweis. `some true`: die Zeichnungsart genügt; `none`: Die Vorschrift sagt nichts (andere Zeichnungsart oder die Person ist nicht nach Abs 1 und 2
    einzutragen, etwa der Gesellschafter in dessen Insolvenzverfahren, `RS0131620`).
    @key p31/abs3/satz1
    @key p31/abs3/satz2 -/
def unterschriftGenuegt (nachAbs1Oder2Einzutragen : Bool) (z : Zeichnung) : Option Bool :=
  if !nachAbs1Oder2Einzutragen then none
  else match z with
    | .persoenlich => some true
    | .beglaubigtEingereicht => some true
    | .hinweisAufAllgemeineBeglaubigte => some true
    | .andere => none

/-! ## Sätze -/

/-- Anmeldung: beim Gericht des Sitzes; Pflichtangaben stets, bedingte nur wenn zutreffend. -/
theorem paragraph28_anmeldung_beispiele :
    anmeldungBeimSitzgericht 3 3 = true ∧ anmeldungBeimSitzgericht 3 4 = false ∧
    anzugebendeTatsachen (fun _ => false) = pflichtangaben ∧
    anzugebendeTatsachen (fun _ => true) = pflichtangaben ++ bedingteAngaben ∧
    anzugebendeTatsachen (fun a => decide (a.paragraph = 4)) = pflichtangaben ++ [⟨4, 2⟩, ⟨4, 3⟩] := by decide

/-- Unterscheidbarkeit: Ohne Firma am Ort `ja`; eine deutlich unterschiedene `ja`; ein feststehender Mangel schlägt Offenes; Firmen an anderen Orten zählen nicht. -/
theorem paragraph29_unterscheidbarkeit_beispiele :
    neueFirmaUnterscheidbar [] = .ja ∧
    neueFirmaUnterscheidbar [⟨true, .ja⟩] = .ja ∧
    neueFirmaUnterscheidbar [⟨true, .ja⟩, ⟨true, .nein⟩, ⟨true, .offen⟩] = .nein ∧
    neueFirmaUnterscheidbar [⟨true, .ja⟩, ⟨true, .offen⟩] = .offen ∧
    neueFirmaUnterscheidbar [⟨false, .nein⟩, ⟨true, .ja⟩] = .ja ∧
    neueFirmaUnterscheidbar [⟨false, .nein⟩] = .ja := by decide

/-- Zusatz bei gleichen Namen nur, wenn die Namen gleich sind und der Unternehmer sie als Firma benützen will; bei der Zweigniederlassung, wenn schon eine gleiche Firma am Ort besteht. -/
theorem paragraph29_zusatz_beispiele :
    zusatzErforderlichGleicheNamen true true = true ∧ zusatzErforderlichGleicheNamen true false = false ∧
    zusatzErforderlichGleicheNamen false true = false ∧
    zusatzErforderlichZweigniederlassung true = true ∧ zusatzErforderlichZweigniederlassung false = false := by decide

/-- Das Gericht des neuen Sitzes (§ 13 Abs 2) trägt eine Sitzverlegung nur ein, wenn § 29 beachtet ist: Ist die Unterscheidbarkeit nicht `ja`, gibt es keinen Eintragungsauftrag
    (`RS0061657`: das Gericht vergleicht die mitgeteilte Firma mit den am selben Ort eingetragenen). -/
theorem sitzverlegung_prueft_unterscheidbarkeit :
    FirmenbuchVerlegungPublizitaet.pruefungsfolge ⟨true, decide (neueFirmaUnterscheidbar [⟨true, .ja⟩] = .ja)⟩ = .eintragen ∧
    FirmenbuchVerlegungPublizitaet.pruefungsfolge ⟨true, decide (neueFirmaUnterscheidbar [⟨true, .nein⟩] = .ja)⟩ = .keinAuftragNachAbs2 ∧
    FirmenbuchVerlegungPublizitaet.pruefungsfolge ⟨true, decide (neueFirmaUnterscheidbar [⟨true, .offen⟩] = .ja)⟩ = .keinAuftragNachAbs2 := by decide

/-- Anmeldepflicht: Firmenänderung, Inhaberwechsel, Sitzverlegung an anderen Ort und Erlöschen; für anderes schweigt § 30. -/
theorem paragraph30_aenderung_beispiele :
    anmeldepflicht .firmenaenderung = some true ∧ anmeldepflicht .inhaberwechsel = some true ∧
    anmeldepflicht .sitzverlegungAnAnderenOrt = some true ∧ anmeldepflicht .erloeschen = some true ∧
    anmeldepflicht .sonstiges = none := by decide

/-- Frist des Erlöschens, beidseitig: Rechtskraft Montag, 5. 10. 2026, rechnerisches Ende Samstag, 5. 12. 2026, verschoben Montag, 7. 12. 2026. Am 5. 12. noch kein Auftrag; am 6. und 7. 12. `offen`;
    am 8. 12. ist die Frist in beiden Lesarten abgelaufen. Ohne Erzwingungsunmöglichkeit nie. -/
theorem erloeschen_fristgrenzen :
    amtswegigesErloeschen (Fristende.argKalender) true .nein ⟨2026, 10, 5⟩ ⟨2026, 12, 5⟩ = .keinAuftragNachSatz2 ∧
    amtswegigesErloeschen (Fristende.argKalender) true .nein ⟨2026, 10, 5⟩ ⟨2026, 12, 6⟩ = .offen ∧
    amtswegigesErloeschen (Fristende.argKalender) true .nein ⟨2026, 10, 5⟩ ⟨2026, 12, 7⟩ = .offen ∧
    amtswegigesErloeschen (Fristende.argKalender) true .nein ⟨2026, 10, 5⟩ ⟨2026, 12, 8⟩ = .einzutragen ∧
    amtswegigesErloeschen (Fristende.argKalender) false .nein ⟨2026, 10, 5⟩ ⟨2026, 12, 8⟩ = .keinAuftragNachSatz2 := by decide +kernel

/-- § 28 Satz 1 und 2: Die Ziffern der Pflichtangaben (§ 3 Z 2, 3, 4, 5, 8, 16 FBG) und der bedingten Angaben (§ 3 Z 6, 9, 11, 15 und § 4 Z 2, 3 FBG), wie sie im Wortlaut stehen; hält jede Zahl fest. -/
theorem anmeldung_ziffern_wortlaut :
    pflichtangaben.map (fun a => (a.paragraph, a.ziffer)) = [(3, 2), (3, 3), (3, 4), (3, 5), (3, 8), (3, 16)] ∧
    bedingteAngaben.map (fun a => (a.paragraph, a.ziffer)) = [(3, 6), (3, 9), (3, 11), (3, 15), (4, 2), (4, 3)] := by decide

/-- Nach `RS0128765` löst ein im Sitzstaat erloschener ausländischer Rechtsträger, dessen Organe mit enden, keinen Auftrag aus, auch nach Ablauf der Frist; der Wortlaut allein würde es tun. Ein Auslandsfall, den der Rechtssatz nicht entscheidet, bleibt `offen`. -/
theorem rechtsprechung_nimmt_ausland_aus :
    amtswegigesErloeschen (Fristende.argKalender) true .ja ⟨2026, 10, 5⟩ ⟨2026, 12, 8⟩ = .keinAuftragNachSatz2 ∧
    amtswegigesErloeschen (Fristende.argKalender) true .offen ⟨2026, 10, 5⟩ ⟨2026, 12, 8⟩ = .offen ∧
    amtswegigesErloeschen (Fristende.argKalender) true .offen ⟨2026, 10, 5⟩ ⟨2026, 12, 5⟩ = .keinAuftragNachSatz2 ∧
    amtswegigesErloeschen (Fristende.argKalender) true .nein ⟨2026, 10, 5⟩ ⟨2026, 12, 8⟩ = .einzutragen := by decide +kernel

/-- Insolvenz: §§ 10 und 15 nicht anzuwenden; sonst keine Aussage. -/
theorem paragraph31_insolvenz_beispiele :
    paragraphen10Und15 true = .nichtAnzuwenden ∧ paragraphen10Und15 false = .keineAussage := by decide

/-- Zeichnung der Unterschrift: persönlich, beglaubigt und Hinweis genügen; andere Arten sagt § 31 nichts. Für Personen, die nicht nach Abs 1 und 2 einzutragen sind, sagt § 31 Abs 3 nichts. -/
theorem paragraph31_unterschrift_beispiele :
    unterschriftGenuegt true .persoenlich = some true ∧ unterschriftGenuegt true .beglaubigtEingereicht = some true ∧
    unterschriftGenuegt true .hinweisAufAllgemeineBeglaubigte = some true ∧ unterschriftGenuegt true .andere = none ∧
    unterschriftGenuegt false .persoenlich = none ∧ unterschriftGenuegt false .hinweisAufAllgemeineBeglaubigte = none := by decide

end AustrianLawLean.UGB.FirmaAnmeldungUnterscheidbarkeit
