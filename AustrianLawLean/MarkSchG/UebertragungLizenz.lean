import AustrianLawLean.MarkSchG.Schutz
import AustrianLawLean.Grundlagen.Datum

/-!
# Marke: Übertragung, Lizenz und Eintragungen im Register (§§ 11, 14, 28 und 28a MSchG 1970)

Wer eine Marke verkaufen, verpfänden oder lizenzieren will: was mit dem Unternehmen mitgeht, wann die Umschreibung abzuweisen ist,
was bis zur Umschreibung nicht geht, wann der Lizenznehmer klagen darf und was für die Eintragung vorzulegen ist.

Fassung: RIS, MSchG (Gesetzesnummer `10002180`): § 11 (`NOR12041060`), § 14 (`NOR40209567`), § 28 (`NOR40209570`), § 28a (`NOR40209594`).

Zitate:
* **§ 11 MSchG:** „Die Marke kann, unabhängig von einem Eigentumswechsel am Unternehmen, für alle oder einen Teil der Waren oder
  Dienstleistungen, für die sie eingetragen ist, übertragen werden. Gehört das Markenrecht zu einem Unternehmen, so geht das
  Markenrecht samt allfälligen Lizenzrechten daran im Falle eines Eigentumswechsels am gesamten Unternehmen auf den neuen Eigentümer
  über, soweit nichts anderes vereinbart worden ist.“ (Abs 1) „Ergibt sich aus dem Antrag auf Umschreibung oder den dazu vorgelegten
  Unterlagen in offensichtlicher Weise, daß die Marke auf Grund des Rechtsüberganges geeignet ist, das Publikum insbesondere über die
  Art, die Beschaffenheit oder die geographische Herkunft der Waren oder Dienstleistungen zu täuschen, so ist der Antrag auf
  Umschreibung abzuweisen, es sei denn, der Erwerber stimmt einer Einschränkung des Waren- und Dienstleistungsverzeichnisses zur
  Beseitigung der Täuschungsgefahr zu.“ (Abs 2) „Solange die Marke nicht umgeschrieben ist, kann das Markenrecht vor dem Patentamt nicht
  geltend gemacht werden und können alle Verständigungen, welche die Marke betreffen, mit Wirkung gegen den Erwerber dem als
  Markeninhaber Eingetragenen zugestellt werden.“ (Abs 3)
* **§ 14 MSchG:** „Die Marke kann für alle oder einen Teil der Waren oder Dienstleistungen, für die sie eingetragen ist, und für das
  gesamte Bundesgebiet oder einen Teil davon Gegenstand von ausschließlichen oder nicht ausschließlichen Lizenzen sein.“ (Abs 1) „Der
  Inhaber einer Marke kann die Rechte aus der Marke gegen einen Lizenznehmer geltend machen, der hinsichtlich 1. der Dauer der Lizenz,
  2. der von der Registrierung erfaßten Form, in der die Marke verwendet werden darf, 3. der Art der Waren oder Dienstleistungen, für
  die die Lizenz erteilt wurde, 4. des Gebietes, in dem die Marke verwendet werden darf, oder 5. der Qualität der vom Lizenznehmer
  hergestellten Waren oder erbrachten Dienstleistungen gegen eine Bestimmung des Lizenzvertrages verstößt.“ (Abs 2) „Der Lizenznehmer
  kann ein Verfahren wegen Verletzung einer Marke nur mit Zustimmung ihres Inhabers anhängig machen. Der Inhaber einer ausschließlichen
  Lizenz kann dies jedoch auch, wenn der Inhaber der Marke nach ausdrücklicher Aufforderung nicht selbst innerhalb einer angemessenen
  Frist Verletzungsklage erhoben hat.“ (Abs 3) „Jeder Lizenznehmer kann einer vom Inhaber der Marke erhobenen Verletzungsklage als
  Nebenintervenient beitreten. Das Interesse an der künftigen Geltendmachung seines eigenen Schadens in einem eigenen Verfahren
  begründet das rechtliche Interesse am Beitritt als Nebenintervenient.“ (Abs 4) „Die Abs. 1 bis 4 gelten auch für angemeldete
  Marken.“ (Abs 5)
* **§ 28 Abs 1 und 2 MSchG:** „Die Umschreibung der Marke, die Eintragung und Löschung von Lizenzrechten sowie von Pfandrechten und
  sonstigen dinglichen Rechten und Maßnahmen der Zwangsvollstreckung erfolgen auf schriftlichen Antrag eines Beteiligten. Die
  Eintragung und Löschung von Pfandrechten, sonstigen dinglichen Rechten und Maßnahmen der Zwangsvollstreckung erfolgt auch auf
  gerichtliches Ersuchen.“ (Abs 1) „Mit dem Antrag ist die Urkunde, auf Grund der die Eintragung geschehen soll, in Kopie vorzulegen.
  Wenn das Original der Urkunde keine öffentliche Urkunde ist, muss sie mit der beglaubigten Unterschrift des über sein Recht
  Verfügenden versehen sein. Im Fall der Umschreibung der Marke kann an Stelle der Urkunde auch eine übereinstimmende Erklärung der
  Parteien oder ihrer Vertreter zur Umschreibung vorgelegt werden.“ (Abs 2)
* **§ 28 Abs 4 MSchG:** „Rechtsstreitigkeiten über Rechte an Marken sowie die Verfahren auf Löschung (§§ 30 bis 34 und §§ 66 bis
  66a), auf Übertragung (§ 30a) sowie auf nachträgliche Feststellung der Ungültigkeit einer Marke (§ 69a) sind auf Antrag im
  Markenregister anzumerken (Streitanmerkung).“
* **§ 28a MSchG:** „Die Übertragung von angemeldeten Marken wird auf schriftlichen Antrag eines Beteiligten in das Register
  eingetragen. Ebenso erfolgt die Eintragung und Löschung von Lizenzrechten sowie von Pfandrechten und sonstigen dinglichen Rechten und
  Maßnahmen der Zwangsvollstreckung zu angemeldeten Marken im Register. § 28 Abs. 1 letzter Satz und Abs. 2 und 3 sowie § 43 Abs. 3 und
  4 des Patentgesetzes 1970 gelten für Registereintragungen bei angemeldeten Marken sinngemäß.“

* **§ 28 Abs 5 MSchG** verweist für Marken auf „§ 43 Abs. 3 und 4 sowie § 45 Abs. 2 des Patentgesetzes 1970“; § 28a Satz 3 für angemeldete
  Marken auf § 43 Abs 3 und 4. Ergänzend gelesen, Patentgesetz 1970: „Die Rangordnung der vorgenannten Rechte wird durch die Reihenfolge
  der an das Patentamt gelangten Eingaben um Eintragung bestimmt, vorausgesetzt, daß die Eingabe zur Eintragung führt.“ (§ 43 Abs 3,
  `NOR40194879`) „Gleichzeitig eingelangte Eingaben genießen die gleiche Rangordnung.“ (§ 43 Abs 4) „Die Streitanmerkung hat die Wirkung,
  daß die Entscheidung auch gegen die Personen, welche erst nach dem Zeitpunkt des Einlangens des Gesuches um Streitanmerkung beim
  Patentamt Eintragungen in das Patentregister erwirkt haben, ihre volle Wirksamkeit äußert.“ (§ 45 Abs 2, `NOR40059397`)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

§ 14 Abs 3 bis 5, § 28 Abs 1 und § 28a gelten in dieser Fassung seit 14. Jänner 2019 (§ 81c Abs 1); die Funktionen dazu antworten für
frühere Tage offen. § 11 (`NOR12041060`) ist älter und hier ohne Stichtag gerechnet.

## Rechtsprechung

* OGH 4Ob3/95 (1995-04-25, Volltext gelesen), RS0066651: »Die Lizenznehmer oder derjenige, der das Markenrecht zwar erworben hat, aber noch
  nicht im Register eingetragen ist, kann vor Gericht gegen Dritte einschreiten.« Nach dem Volltext gilt das nicht gegen den Überträger:
  gegen ihn kann der Erwerber vor der Umschreibung nur aus der Vereinbarung vorgehen. Für Lizenznehmer stammt der Satz aus der Zeit vor
  § 14 Abs 3; seit 14. Jänner 2019 braucht er die Zustimmung des Inhabers. Das Modul rechnet den Gesetzeswortlaut.
* OGH 4Ob199/24d (2025-05-22, Volltext Rz 20 bis 22 gelesen), RS0135420: »Eine solche Leerübertragung setzt ein schuldrechtliches
  Grundgeschäft und eine dingliche Verfügung voraus, die Eintragung im Markenregister ist nur deklarativ.« Das Modul rechnet deshalb die
  Umschreibung nicht als Erwerb.

## Spannungen

* **Lizenzvertrag:** Art 25 Abs 3 der Richtlinie (EU) 2015/2436 (gelesen) lautet: „Unbeschadet der Bestimmungen des Lizenzvertrags kann
  der Lizenznehmer ein Verfahren wegen Verletzung einer Marke nur mit Zustimmung ihres Inhabers anhängig machen.“ und erlaubt dem
  ausschließlichen Lizenznehmer die Klage „nach förmlicher Aufforderung“. § 14 Abs 3 MSchG nennt den Vertragsvorbehalt nicht und
  verlangt eine „ausdrückliche“ Aufforderung. Ob der Vertrag den Weg des ausschließlichen Lizenznehmers ausschließen kann, ist offen;
  `lizenznehmerDarfKlagen` gibt dann statt `ja` offen. Gesucht (RIS, Justiz, 31. Dezember 2026): „MSchG §14“ (37 Rechtssätze) und
  Suchworte „Lizenznehmer UND Verletzungsklage UND Markeninhaber“ (0 Treffer): keine Entscheidung dazu gefunden.
* OGH 4Ob3/24f (2024-06-25, Volltext gelesen, RS0134866): der nach § 14 Abs 4 beigetretene Lizenznehmer ist einfacher, nicht
  streitgenössischer Nebenintervenient (§ 20 ZPO). Das Modul rechnet nur, ob er beitreten darf.

## Annahmen

* Waren und Dienstleistungen stehen als Liste von Nummern; die Liste steht für das Verzeichnis der Marke.
* § 28 Abs 2 verlangt eine Kopie der Urkunde; ob das Original öffentlich ist und ob die Unterschrift beglaubigt ist, gibt der Aufruf an.

## Nicht modelliert

* @nicht-modelliert 10002180/p28/abs3/satz1: Prüfungsbefugnis des Patentamts ohne eigene Folge; das Ergebnis der Prüfung ist eine Tatsache
* @nicht-modelliert 10002180/p28/abs3/satz2: Ermessen (‚kann‘), bei Zweifeln weitere Unterlagen zu verlangen
* @nicht-modelliert 10002180/p28/abs6: Vermerk in der amtlichen Bestätigung auf Antrag, nur Form der Urkunde
* @nicht-modelliert 10002180/p28/abs7: Veröffentlichung der Umschreibung, Amtsorganisation ohne Folge für die Beteiligten

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 14, 28, 28a MSchG 1970 | `teiluebertragung_nur_eingetragener_waren`, `einfache_lizenz_klagt_nur_mit_zustimmung`, `lizenznehmer_verstoss_ausserhalb_der_liste_offen`, `umschreibung_taeuschend_nur_mit_einschraenkung`

namespace AustrianLawLean.MarkSchG.UebertragungLizenz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-- Ab diesem Tag gelten die heutigen Fassungen von § 14 Abs 3 bis 5, § 28 Abs 1 und § 28a. -/
def fassungsbeginn : Datum := ⟨2019, 1, 14⟩

/-- § 11 Abs 1 Satz 1 und § 14 Abs 1: Übertragung oder Lizenz für alle oder einen Teil der eingetragenen Waren und
    Dienstleistungen: `true`, wenn die Auswahl nicht leer ist und nur Eingetragenes enthält. Ein Eigentumswechsel am Unternehmen ist
    dafür nicht nötig.
    @key 10002180/p11/abs1/satz1
    @key 10002180/p14/abs1 -/
def auswahlAusVerzeichnis (eingetragen auswahl : List Nat) : Bool :=
  !auswahl.isEmpty && auswahl.all (eingetragen.contains ·)

/-- Ein Posten, der nicht im Verzeichnis steht, macht die Auswahl unzulässig. -/
theorem teiluebertragung_nur_eingetragener_waren (e : List Nat) (x : Nat) (hx : x ∉ e) (a : List Nat) :
    auswahlAusVerzeichnis e (x :: a) = false := by
  unfold auswahlAusVerzeichnis
  simp [hx]

/-- § 11 Abs 1 Satz 2: Geht die Marke (samt Lizenzrechten) mit dem Unternehmen auf den neuen Eigentümer über? `ja`, wenn sie zum
    Unternehmen gehört, das gesamte Unternehmen den Eigentümer wechselt und nichts anderes vereinbart ist; bei abweichender
    Vereinbarung nein. Fehlt eine der ersten beiden Voraussetzungen, sagt Satz 2 nichts (offen: die Marke kann gesondert nach Satz 1
    übertragen werden).
    @key 10002180/p11/abs1/satz2 -/
def gehtMitUnternehmenUeber (gehoertZumUnternehmen gesamtesUnternehmen abweichendVereinbart : Bool) : Wertung :=
  if gehoertZumUnternehmen && gesamtesUnternehmen then ofBool (!abweichendVereinbart)
  else .offen

/-- Ergebnis des Antrags auf Umschreibung nach § 11 Abs 2. -/
inductive Umschreibung where
  /-- § 11 Abs 2 steht nicht entgegen. -/
  | keinHindernis
  /-- Nur mit eingeschränktem Waren- und Dienstleistungsverzeichnis. -/
  | mitEinschraenkung
  /-- Der Antrag ist abzuweisen. -/
  | abweisen
  /-- Ob die Täuschungsgefahr offensichtlich ist, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 11 Abs 2: `offensichtlichTaeuschend`: Antrag oder Unterlagen zeigen offensichtlich, dass die Marke durch den Übergang täuschen
    kann; `erwerberStimmtZu`: Zustimmung des Erwerbers zur Einschränkung des Verzeichnisses.
    @key 10002180/p11/abs2 -/
def umschreibung (offensichtlichTaeuschend : Wertung) (erwerberStimmtZu : Bool) : Umschreibung :=
  match offensichtlichTaeuschend with
  | .nein => .keinHindernis
  | .ja => if erwerberStimmtZu then .mitEinschraenkung else .abweisen
  | .offen => .offen

/-- Ist die Täuschungsgefahr offensichtlich, wird nie ohne Einschränkung umgeschrieben. -/
theorem umschreibung_taeuschend_nur_mit_einschraenkung (z : Bool) : umschreibung .ja z ≠ .keinHindernis := by
  cases z <;> decide

/-- Was vor dem Patentamt und bei Zustellungen gilt, solange die Marke nicht umgeschrieben ist (§ 11 Abs 3). -/
structure VorUmschreibung where
  /-- Der Erwerber kann das Markenrecht vor dem Patentamt geltend machen. -/
  erwerberKannGeltendMachen : Wertung
  /-- Verständigungen an den Eingetragenen wirken gegen den Erwerber. -/
  zustellungAnEingetragenenWirkt : Wertung
  deriving DecidableEq, Repr

/-- § 11 Abs 3: vor der Umschreibung nein und ja, danach beantwortet Abs 3 beides nicht (offen).
    @key 10002180/p11/abs3 -/
def vorUmschreibung (umgeschrieben : Bool) : VorUmschreibung :=
  if umgeschrieben then ⟨.offen, .offen⟩ else ⟨.nein, .ja⟩

/-- Der Stand der Marke. § 14 Abs 5: die Abs 1 bis 4 gelten auch für angemeldete Marken. -/
inductive Markenstand where
  | eingetragen
  | angemeldet
  /-- Weder eingetragen noch angemeldet. -/
  | keines
  deriving DecidableEq, Repr

/-- Art des Verstoßes des Lizenznehmers gegen den Lizenzvertrag. -/
inductive Verstoss where
  /-- Z 1: Dauer der Lizenz. -/
  | dauer
  /-- Z 2: von der Registrierung erfasste Form. -/
  | form
  /-- Z 3: Art der Waren oder Dienstleistungen. -/
  | warenArt
  /-- Z 4: Gebiet. -/
  | gebiet
  /-- Z 5: Qualität der Waren oder Dienstleistungen. -/
  | qualitaet
  /-- Ein anderer Vertragsverstoß, etwa eine Zahlung. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 14 Abs 2 und 5: Kann der Inhaber die Markenrechte gegen den Lizenznehmer geltend machen? `ja` bei den Verstößen der Z 1 bis 5,
    auch bei angemeldeten Marken. Bei anderen Verstößen und ohne Marke hilft Abs 2 nicht (offen).
    @key 10002180/p14/abs2/satz1
    @key 10002180/p14/abs2/z1
    @key 10002180/p14/abs2/z2
    @key 10002180/p14/abs2/z3
    @key 10002180/p14/abs2/z4
    @key 10002180/p14/abs2/z5
    @key 10002180/p14/abs5 -/
def markenrechtGegenLizenznehmer (s : Markenstand) (v : Verstoss) : Wertung :=
  if s == .keines || v == .sonstiger then .offen else .ja

/-- Ein Verstoß außerhalb der fünf Ziffern macht aus § 14 Abs 2 kein Nein, sondern lässt die Frage offen. -/
theorem lizenznehmer_verstoss_ausserhalb_der_liste_offen (s : Markenstand) :
    markenrechtGegenLizenznehmer s .sonstiger = .offen := by
  cases s <;> rfl

/-- Die Lage des Lizenznehmers, der wegen einer Markenverletzung klagen will. -/
structure Lizenzklage where
  /-- Ausschließliche Lizenz. -/
  ausschliesslich : Bool
  /-- Der Inhaber der Marke stimmt zu. -/
  zustimmung : Bool
  /-- Der Inhaber wurde ausdrücklich aufgefordert. -/
  aufgefordert : Bool
  /-- Der Inhaber hat trotz Aufforderung in angemessener Frist nicht selbst geklagt. -/
  fristOhneKlageAbgelaufen : Wertung
  /-- Der Lizenzvertrag schließt das Klagerecht ohne Zustimmung aus (RL 2015/2436 Art 25 Abs 3, Kopf). -/
  vertragSchliesstAus : Bool := false
  deriving DecidableEq, Repr

/-- § 14 Abs 3 und 5: Darf der Lizenznehmer das Verletzungsverfahren anhängig machen? Mit Zustimmung ja; die ausschließliche Lizenz
    auch, wenn der Inhaber nach ausdrücklicher Aufforderung nicht selbst in angemessener Frist geklagt hat; sonst nein. Schließt der Lizenzvertrag diesen Weg
    aus, ist er offen statt ja (Kopf, Spannungen). Für Tage vor
    dem 14. Jänner 2019 offen.
    @key 10002180/p14/abs3/satz1
    @key 10002180/p14/abs3/satz2 -/
def lizenznehmerDarfKlagen (tag : Datum) (s : Markenstand) (k : Lizenzklage) : Wertung :=
  if Datum.lt tag fassungsbeginn || s == .keines then .offen
  else if k.zustimmung then .ja
  else if k.ausschliesslich && k.aufgefordert then
    if k.vertragSchliesstAus then und k.fristOhneKlageAbgelaufen .offen else k.fristOhneKlageAbgelaufen
  else .nein

/-- Wer keine ausschließliche Lizenz hat, klagt nur mit Zustimmung des Inhabers. -/
theorem einfache_lizenz_klagt_nur_mit_zustimmung (tag : Datum) (s : Markenstand) (k : Lizenzklage)
    (ht : Datum.lt tag fassungsbeginn = false) (hs : s ≠ .keines) (ha : k.ausschliesslich = false) :
    lizenznehmerDarfKlagen tag s k = .ja ↔ k.zustimmung = true := by
  unfold lizenznehmerDarfKlagen
  cases hz : k.zustimmung <;> cases s <;> simp_all

/-- § 14 Abs 4 und 5: Darf der Lizenznehmer der Verletzungsklage des Inhabers als Nebenintervenient beitreten? Das Interesse an der
    eigenen späteren Schadenersatzforderung genügt; eine weitere Voraussetzung nennt Abs 4 nicht. Ohne Klage des Inhabers nein. Für
    andere als Lizenznehmer sagt Abs 4 nichts: offen (eine Nebenintervention nach § 17 ZPO ist hier nicht gerechnet).
    @key 10002180/p14/abs4/satz1
    @key 10002180/p14/abs4/satz2 -/
def beitrittZurKlageDesInhabers (tag : Datum) (s : Markenstand) (lizenznehmer inhaberKlagt : Bool) : Wertung :=
  if Datum.lt tag fassungsbeginn || s == .keines then .offen
  else if !lizenznehmer then .offen
  else ofBool inhaberKlagt

/-- Was eingetragen oder angemerkt werden soll (§ 28 Abs 1, § 28a). -/
inductive Registergegenstand where
  /-- Umschreibung (Übertragung). -/
  | umschreibung
  /-- Lizenzrecht (Eintragung oder Löschung). -/
  | lizenz
  /-- Pfandrecht, sonstiges dingliches Recht oder Maßnahme der Zwangsvollstreckung. -/
  | pfandOderExekution
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und § 28a Satz 1 und 2: Wird die Eintragung eingeleitet? Durch schriftlichen Antrag eines Beteiligten, bei Pfandrechten,
    dinglichen Rechten und Zwangsvollstreckung auch durch Ersuchen des Gerichts. Bei angemeldeten Marken gilt die Ergänzung über das
    Gericht nach § 28a Satz 3 sinngemäß. Ohne Marke offen.
    @key 10002180/p28/abs1/satz1
    @key 10002180/p28/abs1/satz2
    @key 10002180/p28a/t1/satz1
    @key 10002180/p28a/t1/satz2
    @key 10002180/p28a/t1/satz3 -/
def eintragungEingeleitet (tag : Datum) (s : Markenstand) (g : Registergegenstand) (antragEinesBeteiligten gerichtsErsuchen : Bool) :
    Wertung :=
  if Datum.lt tag fassungsbeginn || s == .keines then .offen
  else ofBool (antragEinesBeteiligten || (g == .pfandOderExekution && gerichtsErsuchen))

/-- Die vorgelegten Unterlagen zum Antrag (§ 28 Abs 2). -/
structure Urkunde where
  /-- Kopie der Urkunde liegt vor. -/
  kopie : Bool
  /-- Das Original ist eine öffentliche Urkunde. -/
  originalOeffentlich : Bool
  /-- Die Unterschrift des Verfügenden ist beglaubigt. -/
  unterschriftBeglaubigt : Bool
  /-- Eine übereinstimmende Erklärung der Parteien oder ihrer Vertreter zur Umschreibung liegt vor. -/
  erklaerungBeider : Bool
  deriving DecidableEq, Repr

/-- § 28 Abs 2 (bei angemeldeten Marken über § 28a Satz 3): Genügen die Unterlagen? Die Urkunde in Kopie, bei privatem Original mit
    beglaubigter Unterschrift; bei der Umschreibung stattdessen die übereinstimmende Erklärung.
    @key 10002180/p28/abs2/satz1
    @key 10002180/p28/abs2/satz2
    @key 10002180/p28/abs2/satz3 -/
def unterlagenGenuegen (g : Registergegenstand) (u : Urkunde) : Bool :=
  (u.kopie && (u.originalOeffentlich || u.unterschriftBeglaubigt)) || (g == .umschreibung && u.erklaerungBeider)

/-- Gegenstand eines Verfahrens nach § 28 Abs 4. -/
inductive Streit where
  /-- Rechtsstreit über Rechte an der Marke. -/
  | rechteAnMarke
  /-- Löschungsverfahren (§§ 30 bis 34, 66 bis 66a). -/
  | loeschung
  /-- Übertragungsverfahren (§ 30a). -/
  | uebertragung
  /-- Nachträgliche Feststellung der Ungültigkeit (§ 69a). -/
  | ungueltigkeit
  /-- Etwas anderes, etwa eine Verletzungsklage ohne Streit über das Recht an der Marke. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 28 Abs 4: Ist eine Streitanmerkung im Register vorzunehmen? Bei den vier Arten auf Antrag ja, ohne Antrag nein; bei anderen
    Verfahren sagt Abs 4 nichts (offen).
    @key 10002180/p28/abs4 -/
def streitanmerkung (s : Streit) (antrag : Bool) : Wertung :=
  if s == .anderes then .offen else ofBool antrag

/-- Rang zweier Eingaben (§ 43 Abs 3 und 4 Patentgesetz 1970 über § 28 Abs 5 und § 28a). -/
inductive Rang where
  /-- Die erste Eingabe geht vor. -/
  | ersteVor
  /-- Die zweite Eingabe geht vor. -/
  | zweiteVor
  /-- Gleicher Rang (gleichzeitig eingelangt). -/
  | gleich
  /-- Die Regel ordnet nicht: eine Eingabe führt nicht zur Eintragung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 28 Abs 5: Die Rangordnung folgt dem Einlangen beim Patentamt (Zeitpunkte als fortlaufende Zahlen), vorausgesetzt, die Eingabe
    führt zur Eintragung.
    @key 10002180/p28/abs5 -/
def rangordnung (einlangenErste einlangenZweite : Nat) (ersteFuehrtZurEintragung zweiteFuehrtZurEintragung : Bool) : Rang :=
  if !(ersteFuehrtZurEintragung && zweiteFuehrtZurEintragung) then .offen
  else if einlangenErste < einlangenZweite then .ersteVor
  else if einlangenZweite < einlangenErste then .zweiteVor
  else .gleich

/-- § 28 Abs 5 (§ 45 Abs 2 Patentgesetz 1970): Wirkt die Entscheidung im angemerkten Streit auch gegen eine Person, die später
    eingetragen wurde? Der Text stellt darauf ab, ob sie die Eintragung „erst nach dem Zeitpunkt des Einlangens des Gesuches um
    Streitanmerkung“ erwirkt hat. **Lesart:** `einlangenEintragung` ist der Zeitpunkt, zu dem das Gesuch um die spätere Eintragung
    einlangte (Rang nach Einlangen wie § 43 Abs 3); wer danach einlangte, hat auch danach erwirkt, also `ja`. War das Gesuch früher da,
    wird die Eintragung aber erst nachher bewirkt, ist offen.
    @key 10002180/p28/abs5 -/
def wirktGegenSpaeteren (einlangenStreitanmerkung einlangenEintragung : Nat) : Wertung :=
  if einlangenStreitanmerkung < einlangenEintragung then .ja else .offen

/-- Beispiele zu §§ 11 und 14: Auswahl, Mitgehen mit dem Unternehmen, Umschreibung, Klagerechte. -/
example :
    let t : Datum := ⟨2027, 1, 4⟩
    let k : Lizenzklage := ⟨true, false, true, .ja, false⟩
    auswahlAusVerzeichnis [9, 35, 42] [35] = true ∧ auswahlAusVerzeichnis [9, 35, 42] [9, 35, 42] = true ∧
    auswahlAusVerzeichnis [9, 35, 42] [] = false ∧ auswahlAusVerzeichnis [9, 35, 42] [35, 25] = false ∧
    gehtMitUnternehmenUeber true true false = .ja ∧ gehtMitUnternehmenUeber true true true = .nein ∧
    gehtMitUnternehmenUeber true false false = .offen ∧ gehtMitUnternehmenUeber false true false = .offen ∧
    umschreibung .nein false = .keinHindernis ∧ umschreibung .ja false = .abweisen ∧ umschreibung .ja true = .mitEinschraenkung ∧
    umschreibung .offen false = .offen ∧ umschreibung .offen true = .offen ∧
    vorUmschreibung false = ⟨.nein, .ja⟩ ∧ vorUmschreibung true = ⟨.offen, .offen⟩ ∧
    markenrechtGegenLizenznehmer .eingetragen .dauer = .ja ∧ markenrechtGegenLizenznehmer .eingetragen .form = .ja ∧
    markenrechtGegenLizenznehmer .eingetragen .warenArt = .ja ∧ markenrechtGegenLizenznehmer .eingetragen .gebiet = .ja ∧
    markenrechtGegenLizenznehmer .angemeldet .qualitaet = .ja ∧ markenrechtGegenLizenznehmer .keines .dauer = .offen ∧
    lizenznehmerDarfKlagen t .eingetragen k = .ja ∧ lizenznehmerDarfKlagen t .angemeldet k = .ja ∧
    lizenznehmerDarfKlagen t .eingetragen { k with aufgefordert := false } = .nein ∧
    lizenznehmerDarfKlagen t .eingetragen { k with ausschliesslich := false } = .nein ∧
    lizenznehmerDarfKlagen t .eingetragen { k with fristOhneKlageAbgelaufen := .nein } = .nein ∧
    lizenznehmerDarfKlagen t .eingetragen { k with fristOhneKlageAbgelaufen := .offen } = .offen ∧
    lizenznehmerDarfKlagen t .eingetragen { k with vertragSchliesstAus := true } = .offen ∧
    lizenznehmerDarfKlagen t .eingetragen { k with vertragSchliesstAus := true, fristOhneKlageAbgelaufen := .nein } = .nein ∧
    lizenznehmerDarfKlagen t .eingetragen { k with vertragSchliesstAus := true, zustimmung := true } = .ja ∧
    lizenznehmerDarfKlagen t .eingetragen { k with zustimmung := true, ausschliesslich := false } = .ja ∧
    lizenznehmerDarfKlagen ⟨2019, 1, 13⟩ .eingetragen k = .offen ∧ lizenznehmerDarfKlagen fassungsbeginn .eingetragen k = .ja ∧
    lizenznehmerDarfKlagen t .keines k = .offen ∧
    beitrittZurKlageDesInhabers t .eingetragen true true = .ja ∧ beitrittZurKlageDesInhabers t .eingetragen false true = .offen ∧
    beitrittZurKlageDesInhabers t .eingetragen false false = .offen ∧
    beitrittZurKlageDesInhabers t .angemeldet true false = .nein ∧ beitrittZurKlageDesInhabers t .keines true true = .offen ∧
    beitrittZurKlageDesInhabers ⟨2019, 1, 13⟩ .eingetragen true true = .offen ∧
    beitrittZurKlageDesInhabers fassungsbeginn .eingetragen true true = .ja := by decide

example : rangordnung 1 2 true true = .ersteVor ∧ rangordnung 2 1 true true = .zweiteVor ∧ rangordnung 2 2 true true = .gleich ∧
    rangordnung 1 2 false true = .offen ∧ rangordnung 1 2 true false = .offen ∧
    wirktGegenSpaeteren 1 2 = .ja ∧ wirktGegenSpaeteren 2 2 = .offen ∧ wirktGegenSpaeteren 3 2 = .offen := by decide

/-- Beispiele zu §§ 28 und 28a: Antrag, Gericht, Unterlagen, Streitanmerkung. -/
example :
    let t : Datum := ⟨2027, 1, 4⟩
    let u : Urkunde := ⟨true, false, true, false⟩
    eintragungEingeleitet t .eingetragen .umschreibung true false = .ja ∧
    eintragungEingeleitet t .eingetragen .umschreibung false true = .nein ∧
    eintragungEingeleitet t .angemeldet .pfandOderExekution false true = .ja ∧
    eintragungEingeleitet t .eingetragen .lizenz false false = .nein ∧ eintragungEingeleitet t .keines .lizenz true true = .offen ∧
    eintragungEingeleitet ⟨2019, 1, 13⟩ .eingetragen .lizenz true false = .offen ∧
    eintragungEingeleitet fassungsbeginn .eingetragen .lizenz true false = .ja ∧
    unterlagenGenuegen .lizenz u = true ∧ unterlagenGenuegen .lizenz { u with unterschriftBeglaubigt := false } = false ∧
    unterlagenGenuegen .lizenz { u with unterschriftBeglaubigt := false, originalOeffentlich := true } = true ∧
    unterlagenGenuegen .lizenz { u with kopie := false, erklaerungBeider := true } = false ∧
    unterlagenGenuegen .umschreibung { u with kopie := false, erklaerungBeider := true } = true ∧
    unterlagenGenuegen .umschreibung { u with kopie := false } = false ∧
    streitanmerkung .rechteAnMarke true = .ja ∧ streitanmerkung .loeschung true = .ja ∧ streitanmerkung .uebertragung true = .ja ∧
    streitanmerkung .ungueltigkeit true = .ja ∧ streitanmerkung .loeschung false = .nein ∧ streitanmerkung .anderes true = .offen := by
  decide

/-- Erster Tag der Fassung (14. Jänner 2019). -/
example :
    lizenznehmerDarfKlagen ⟨2019, 1, 14⟩ .eingetragen ⟨false, true, false, .nein, false⟩ = .ja ∧
    beitrittZurKlageDesInhabers ⟨2019, 1, 14⟩ .eingetragen true true = .ja := by decide

end AustrianLawLean.MarkSchG.UebertragungLizenz
