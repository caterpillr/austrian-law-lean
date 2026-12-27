import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.SPG.GefaehrlicherAngriff
import AustrianLawLean.SPG.Identitaet
import AustrianLawLean.VwGVG.Beschwerde

/-!
# Darf die Polizei meine Fingerabdrücke und Fotos nehmen? (§§ 64 bis 66, 77, 78 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 64 (`NOR40202137`) in Kraft ab 25. Mai 2018, § 65 (`NOR40239009`) ab 7. März 2023, § 65a (`NOR40032763`) ab 1. Oktober 2002, § 66 (`NOR12063368`) ab 1. Mai 1993, § 77 (`NOR40185367`) ab 1. August 2016, § 78 (`NOR12067215`) ab 1. September 1999.

* **Ein Verdacht allein genügt nicht:** Es muss um eine vorsätzliche gerichtlich strafbare Tat gehen. Dazu muss die Maßnahme nötig scheinen, um weitere Angriffe zu verhindern, oder die Tat gehört zu einer kriminellen Verbindung.
* **Zuerst eine Aufforderung mit Grund:** Wer ihr nicht folgt, bekommt in der Regel einen Bescheid. Gegen ihn kann man sich binnen vier Wochen beschweren.
* **Ohne Bescheid:** wenn man aus demselben Grund schon festgehalten wird oder zur Vernehmung in der Dienststelle ist.
* **Zwang:** erlaubt, soweit er den Körper nicht verletzt.
* **Auch Unverdächtige:** zum Aussortieren ihrer Spuren, etwa die Bewohner nach einem Einbruch.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 64, 65, 65a, 66, 77 und 78 SPG. Zu §§ 65a und 66 gab es keine Treffer. Zu § 65 gibt es beim VwGH über hundert Rechtssätze; gelesen wurden die neuesten und die meistzitierten.

* **VwGH Ra 2024/01/0037** (Dokumentnummer `JWR_2024010037_20251211L18`): Bei einer kriminellen Verbindung bedarf es »keiner separaten Prüfung der Straffälligkeitsgefahr«.
* **VwGH Ra 2024/01/0037** (Dokumentnummer `JWR_2024010037_20251211L05`): Sonst »reicht eine abstrakte Form von Wahrscheinlichkeit, die an der verwirklichten Tat anknüpft«. Eine besondere Rückfallgefahr muss die Behörde nicht mehr nachweisen.
* **VwGH Ra 2024/01/0037** (Dokumentnummer `JWR_2024010037_20251211L06`): Die Behörde muss aber begründen, »auf welche Überlegungen sie das Vorbeugungserfordernis stützt«.
* **VfGH B924/11** (Dokumentnummer `JFR_09889080_11B00924_01`): Fehlt diese Begründung, ist der Bescheid verfassungswidrig. Sie ist »durch Darlegungen in der Gegenschrift nicht nachholbar«.
* **VfGH G90/2013** (Dokumentnummer `JFR_20140623_13G00090_01`): Die frühere Fassung des § 65 Abs 1 war verfassungswidrig. Sie ließ jeden Verdacht genügen, auch den einer Verwaltungsübertretung oder einer fahrlässigen Tat.
* **VfGH G148/2014** (Dokumentnummer `JFR_20141202_14G00148_01`): Eine Beschwerde gegen den Bescheid hat aufschiebende Wirkung. Der »generelle Ausschluss der aufschiebenden Wirkung« war verfassungswidrig. Die Behörde kann sie nur im Einzelfall ausschließen (§ 13 Abs 2 VwGVG).
* **VwGH 2011/01/0155** (Dokumentnummer `JWR_2011010155_20120315X01`), zur damaligen Beschwerde an den VwGH: Hat man bei der Behandlung freiwillig mitgemacht und beschwert sich erst danach, »fehlt ihr die Berechtigung zu ihrer Erhebung«. Ob das auch für die heutige Beschwerde an das Landesverwaltungsgericht gilt, ist hier nicht geprüft.
* **VwGH Ro 2020/01/0010** (Dokumentnummer `JWR_2020010010_20200907J06`): Eine Untersuchung »allein mit dem Zweck, an der Aufklärung von (gerichtlich) strafbaren Handlungen mitzuwirken«, richtet sich nach der Strafprozessordnung und nicht nach §§ 65 und 77.
* **VwGH 2011/01/0184** (Dokumentnummer `JWR_2011010184_20130919X01`): Den Bescheid erlassen »die Bezirksverwaltungsbehörden«, nicht die damaligen Sicherheitsdirektionen.

Unionsrecht: Art 10 der Richtlinie (EU) 2016/680 erlaubt biometrische und genetische Daten nur, wenn sie unbedingt erforderlich sind. Dazu der EuGH (CELLAR, abgefragt am 27. Dezember 2026):

* **EuGH 26. 1. 2023, C-205/21 (Ministerstvo na vatreshnite raboti), ECLI:EU:C:2023:49:** Die Polizei darf nicht von allen Beschuldigten einer vorsätzlichen Offizialstraftat systematisch Fingerabdrücke, Fotos und DNA nehmen, ohne zu prüfen und nachzuweisen, dass das unbedingt erforderlich ist und nichts Milderes genügt.
* **EuGH 28. 11. 2024, C-80/23 (Ministerstvo na vatreshnite raboti II), ECLI:EU:C:2024:991:** Diese Prüfung muss die Behörde selbst machen. Das Gericht kann sie nicht nachholen.
* **EuGH 20. 11. 2025, C-57/23 (Policejní prezidium), ECLI:EU:C:2025:905:** Ein Gesetz darf die Abnahme bei allen Verdächtigen einer Vorsatztat erlauben, wenn die Behörden nach dem Gesetz oder der Rechtsprechung alle Anforderungen der Richtlinie einhalten müssen.
* **EuGH 19. 3. 2026, C-371/24 (Comdribus), ECLI:EU:C:2026:219:** Der bloße Verdacht genügt nicht. Die Behörde muss in jedem Einzelfall prüfen und begründen, dass die Abnahme unbedingt erforderlich ist.

## Spannungen

### Kriminelle Verbindung: Der VwGH verlangt keine eigene Prognose, der EuGH eine Prüfung in jedem Einzelfall
**Art:** Unionsrecht

**Wortlaut:** § 65 Abs 1 SPG lässt genügen, dass der Verdächtige „im Rahmen einer kriminellen Verbindung tätig wurde“ (`NOR40239009`). § 51 Abs 1 SPG und § 39 DSG (`NOR40195935`) verlangen bei biometrischen Daten, dass die Verarbeitung unbedingt erforderlich ist.

**Rechtsprechung:** VwGH Ra 2024/01/0037 (Dokumentnummer `JWR_2024010037_20251211L18`): Es bedarf »keiner separaten Prüfung der Straffälligkeitsgefahr«. EuGH C-371/24 (Rn 41, 54, 75): Der Verdacht allein macht die Abnahme noch nicht unbedingt erforderlich; die Behörde muss das in jedem Einzelfall prüfen und begründen.

**Modell:** `Anlass.traegt` folgt dem Gesetz und dem VwGH: Eine Rückfallprognose braucht es hier nicht. `darfBehandeln` verlangt aber in jedem Fall, dass die Behandlung unbedingt erforderlich ist. Prüft die Behörde das nicht, trägt auch die kriminelle Verbindung die Abnahme nicht (`spg_ed_unbedingt_erforderlich`).

## Befunde

* **Kriminelle Verbindung** (`spg_ed_verdacht`): Hier fragt das Gesetz nicht eigens, ob weitere Taten drohen. Sonst muss die Behörde das begründen.
* **Immer eine Prüfung im Einzelfall** (`spg_ed_unbedingt_erforderlich`): Die Behörde muss für diesen Menschen begründen, dass die Abnahme unbedingt erforderlich ist. Das gilt auch bei einer kriminellen Verbindung.
* **Fahrlässige Taten und Verwaltungsübertretungen reichen nicht** (`spg_ed_verdacht`).
* **Nach einer Verurteilung** (`spg_ed_verurteilt`): Der Verdacht gilt als fortbestehend. Die Polizei darf also auch danach noch Fingerabdrücke nehmen.
* **Bescheid oder nicht** (`spg_ed_ablauf`): Wer nur wegen etwas anderem festgehalten wird, hat Anspruch auf einen Bescheid.

## Auslegung

* **Zweck der Wiedererkennung** (§ 64 Abs 2): Das Modell bezieht ihn auf alle genannten Verfahren, nicht nur auf die Schriftprobe.
* **Grundlos aufgefordert:** Das Modell sagt nur, dass die Behandlung dann nicht erlaubt ist (`nichtErlaubt`). Ob man trotzdem mitwirken muss, regelt das Gesetz nicht.
* **Unbedingt erforderlich:** Der Parameter fasst zwei Prüfungen zusammen, die Verhältnismäßigkeit (§ 29 SPG) und die unbedingte Erforderlichkeit bei biometrischen Daten (§ 51 Abs 1 SPG, § 39 DSG, Art 10 der Richtlinie). Das Modell verlangt sie bei jeder Behandlung.
* **Bescheid ohne Anzeige:** § 77 Abs 3 sagt nur, dass nach einer Anzeige an die Staatsanwaltschaft keine eigenen Ermittlungen nötig sind. Sonst bleibt `eigeneErmittlungen` offen.
* **Mundhöhlenabstrich mit Zwang:** Ob er in die körperliche Integrität eingreift, ist im SPG nicht geregelt und bleibt eine Eingabe.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Alle Bestimmungen zusammen gelten so seit 7. März 2023; für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p64/abs1: Begriff ‚Erkennungsdienst‘, ohne eigene Rechtsfolge.
* @nicht-modelliert p64/abs4: Begriff ‚erkennungsdienstliche Daten‘, ohne eigene Rechtsfolge.
* @nicht-modelliert p65/abs4/satz2: Anmerkung des RIS zu einem aufgehobenen Absatz.
* Maßnahmen zur Aufklärung einer Tat nach der Strafprozessordnung (`StPO/IdentitaetKoerperlicheUntersuchung`).
* DNA (`SPG/DnaUntersuchung`), Speichern und Weitergeben (`SPG/ErkennungsdienstDaten`), Löschen (`SPG/ErkennungsdienstLoeschung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 64 bis 66, 77, 78 SPG; VwGH Ra 2024/01/0037, Ro 2020/01/0010; VfGH G148/2014, B924/11, G90/2013; EuGH C-205/21, C-80/23, C-57/23, C-371/24 | `spg_ed_begriff`, `spg_ed_personsfeststellung`, `spg_ed_verurteilt`, `spg_ed_verdacht`, `spg_ed_unbedingt_erforderlich`, `spg_ed_unverdaechtig`, `spg_ed_mitspeichern`, `spg_ed_vermisst`, `spg_ed_leiche`, `spg_ed_ablauf`, `spg_ed_vorfuehrung_zwang`, `spg_ed_beschwerde`

namespace AustrianLawLean.SPG.Erkennungsdienst

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Begriffe -/

inductive Verfahren where
  | fingerabdruck
  | mundhoehlenabstrich
  | foto
  | messung
  | stimmprobe
  /-- Äußerliche körperliche Merkmale, zum Beispiel eine Tätowierung. -/
  | koerpermerkmal
  | schriftprobe
  /-- Ein anderes technisches Verfahren. `biometrisch`: Es stellt biometrische oder genetische Daten fest. -/
  | anderes (biometrisch : Wertung)
  deriving DecidableEq, Repr

/-- § 64 Abs 2: Ist das eine erkennungsdienstliche Maßnahme? `zurWiedererkennung`: Zweck ist die Wiedererkennung eines Menschen.
    * @key p64/abs2 -/
def Verfahren.massnahme (zurWiedererkennung : Wertung) : Verfahren → Wertung
  | .anderes biometrisch => und biometrisch zurWiedererkennung
  | _ => zurWiedererkennung

/-- § 64 Abs 3: Ist die Maßnahme eine Behandlung? Dazu muss der Betroffene mitwirken müssen; das Foto aus einer Überwachungskamera ist keine.
    * @key p64/abs3 -/
def Verfahren.behandlung (v : Verfahren) (zurWiedererkennung mitwirkungNoetig : Wertung) : Wertung := und (v.massnahme zurWiedererkennung) mitwirkungNoetig

/-- Womit die Daten verbunden sind. -/
structure Zuordnung where
  name : Bool
  geschlecht : Bool
  geburtsdatum : Bool
  geburtsort : Bool
  elternnamen : Bool
  /-- Die Zuordnung ist abgesichert und plausibel. -/
  plausibel : Wertung
  deriving DecidableEq, Repr

/-- § 64 Abs 5: Ist die Person festgestellt?
    * @key p64/abs5 -/
def Zuordnung.personFestgestellt (z : Zuordnung) : Wertung := und (ofBool (z.name && z.geschlecht && z.geburtsdatum && z.geburtsort && z.elternnamen)) z.plausibel

/-- Was gegen jemanden vorliegt. -/
structure Verdachtslage where
  /-- Verdacht einer Tat mit gerichtlicher Strafe. -/
  verdacht : Wertung
  /-- Wegen dieser Tat rechtskräftig verurteilt. -/
  verurteilt : Bool
  /-- Es geht um eine vorsätzliche Handlung, die gerichtlich strafbar ist. -/
  gerichtlichVorsaetzlich : Wertung
  deriving DecidableEq, Repr

/-- § 64 Abs 6: Besteht der nötige Verdacht? Nach einer Verurteilung wegen dieser Tat bleibt er bestehen.
    * @key p64/abs6 -/
def Verdachtslage.besteht (v : Verdachtslage) : Wertung := und v.gerichtlichVorsaetzlich (oder (ofBool v.verurteilt) v.verdacht)

/-! ## Voraussetzungen -/

/-- Warum die Polizei jemanden behandeln will. -/
inductive Anlass where
  /-- § 65 Abs 1. `verbindung`: Er wurde im Rahmen einer kriminellen Verbindung tätig (`GefaehrlicherAngriff.kriminelleVerbindung`). `wegenTat`, `wegenPersoenlichkeit`: Wegen der Art oder Ausführung der Tat oder wegen seiner Persönlichkeit scheint die Behandlung nötig, um gefährlichen Angriffen vorzubeugen. -/
  | verdacht (lage : Verdachtslage) (verbindung wegenTat wegenPersoenlichkeit : Wertung)
  /-- § 65 Abs 2. Er ist selbst nicht verdächtig, hatte aber Gelegenheit, Spuren zu hinterlassen. `notwendig`: um vorhandene Spuren auszuwerten. -/
  | spurenAussortieren (vorsatztat gelegenheit notwendig : Wertung)
  /-- § 65 Abs 3. Die Identität muss nach § 35 festgestellt werden. `andersMoeglich`: Das geht auf andere Weise und verhältnismäßig. -/
  | identitaet (grund : Identitaet.Grund) (andersMoeglich : Wertung)
  deriving DecidableEq, Repr

/-- § 65 Abs 1 bis 3: Trägt der Anlass?
    * @key p65/abs1
    * @key p65/abs2
    * @key p65/abs3 -/
def Anlass.traegt : Anlass → Wertung
  | .verdacht lage verbindung wegenTat wegenPersoenlichkeit => und lage.besteht (oder verbindung (oder wegenTat wegenPersoenlichkeit))
  | .spurenAussortieren vorsatztat gelegenheit notwendig => und vorsatztat (und gelegenheit notwendig)
  | .identitaet grund andersMoeglich => und grund.traegt (nicht andersMoeglich)

/-- §§ 65, 29, 51 Abs 1: Darf die Polizei diesen Menschen erkennungsdienstlich behandeln? `unbedingtErforderlich`: Die Behörde hat für diesen Fall geprüft und begründet, dass die Behandlung unbedingt erforderlich und verhältnismäßig ist. -/
def darfBehandeln (a : Anlass) (unbedingtErforderlich : Wertung) : Wertung := und a.traegt unbedingtErforderlich

inductive Angabe where
  /-- Namen, Geschlecht, Geburtsdatum und Geburtsort, Staatsangehörigkeit, Eltern, Aliasdaten, Ausweisdaten samt Kopie. -/
  | identitaet
  /-- Hinweis auf Gefahren beim Einschreiten. `besondereKategorie`: zum Beispiel Gesundheitsdaten. `lebenswichtig`: zur Wahrung lebenswichtiger Interessen erforderlich. -/
  | gefaehrlichkeit (besondereKategorie : Bool) (lebenswichtig : Wertung)
  /-- Der Grund der Maßnahme. -/
  | grund
  deriving DecidableEq, Repr

/-- § 65 Abs 6 Satz 1: Darf die Polizei diese Angabe mit den Fingerabdrücken und Fotos speichern?
    * @key p65/abs6/satz1 -/
def Angabe.erlaubt : Angabe → Wertung
  | .identitaet | .grund => ja
  | .gefaehrlichkeit besondereKategorie lebenswichtig => oder (ofBool (!besondereKategorie)) lebenswichtig

/-- § 65 Abs 6 Satz 2: Erlaubt dieser Absatz eine Personsfeststellung? Er nennt nur Verdächtige. Für die anderen Anlässe sagt er nichts.
    * @key p65/abs6/satz2 -/
def Anlass.personsfeststellung : Anlass → Wertung
  | .verdacht lage verbindung wegenTat wegenPersoenlichkeit => (Anlass.verdacht lage verbindung wegenTat wegenPersoenlichkeit).traegt
  | _ => offen

/-! ## Vermisste und Tote -/

inductive Befuerchtung where
  | suizid
  | gewalttat
  | unfall
  /-- Etwas anderes, zum Beispiel: Er ist weggezogen. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 65a Satz 1: Darf die Polizei Fingerabdrücke oder DNA eines Vermissten ermitteln? `tatsachen`: Bestimmte Tatsachen sprechen dafür.
    * @key p65a/t1/satz1 -/
def Befuerchtung.vermisstenspuren (tatsachen : Wertung) : Befuerchtung → Wertung
  | .anderes => nein
  | _ => tatsachen

inductive Hinweis where
  /-- Es ist eine amtliche Ermittlung. -/
  | amtlich
  /-- Die Mitwirkung ist freiwillig. -/
  | freiwillig
  deriving DecidableEq, Repr

/-- § 65a Satz 2: Was muss die Polizei einem Dritten sagen, zum Beispiel einem Angehörigen, der die Zahnbürste herausgeben soll?
    * @key p65a/t1/satz2 -/
def hinweise (nurMitHilfeDesDritten : Bool) : List Hinweis := if nurMitHilfeDesDritten then [.amtlich, .freiwillig] else []

/-- § 66: Darf die Polizei einer Leiche Fingerabdrücke nehmen? Weil die Identität nicht feststeht (Abs 1) oder um zu prüfen, ob Spuren eines gefährlichen Angriffs von diesem Menschen stammen (Abs 2).
    * @key p66/abs1
    * @key p66/abs2 -/
def anLeiche (identitaetStehtFest spurenEinesAngriffs vermutlichVonIhm : Wertung) : Wertung := oder (nicht identitaetStehtFest) (und spurenEinesAngriffs vermutlichVonIhm)

/-! ## Ablauf -/

/-- Wo man gerade ist. -/
inductive Aufenthalt where
  | inFreiheit
  /-- Angehalten aus dem Grund, der auch die Behandlung trägt. -/
  | angehaltenDeswegen
  /-- Angehalten aus einem anderen Grund. -/
  | angehaltenAndererGrund
  /-- Zur Vernehmung nach der Strafprozessordnung schon in der Dienststelle. -/
  | zurVernehmungDa
  deriving DecidableEq, Repr

inductive Schritt where
  /-- Der Anlass trägt nicht, die Behandlung ist nicht erlaubt. -/
  | nichtErlaubt
  /-- Formlos auffordern und den Grund nennen. -/
  | auffordern
  /-- Der Betroffene macht mit. -/
  | durchfuehren
  /-- Die Pflicht zur Mitwirkung mit Bescheid auferlegen. -/
  | bescheid
  /-- Es besteht Mitwirkungspflicht auch ohne Bescheid. -/
  | pflichtOhneBescheid
  | offen
  deriving DecidableEq, Repr

/-- §§ 65 Abs 4, 77 Abs 1 und 2: Was ist der nächste Schritt? `darf`: Ergebnis von `darfBehandeln`. `aufgefordertMitGrund`: Die Behörde hat formlos aufgefordert und den Grund genannt.
    * @key p65/abs4/satz1
    * @key p77/abs1
    * @key p77/abs2/satz1
    * @key p77/abs2/satz2 -/
def naechsterSchritt (darf : Wertung) (aufgefordertMitGrund machtMit : Bool) (wo : Aufenthalt) : Schritt := match darf with
  | .nein => .nichtErlaubt
  | .offen => .offen
  | .ja =>
    if !aufgefordertMitGrund then .auffordern
    else if machtMit then .durchfuehren
    else match wo with
      | .angehaltenDeswegen | .zurVernehmungDa => .pflichtOhneBescheid
      | .inFreiheit | .angehaltenAndererGrund => .bescheid

structure Bescheidweg where
  /-- Die Behörde muss selbst ermitteln. -/
  eigeneErmittlungen : Wertung
  /-- Der Bescheid darf zugleich eine Ladung enthalten. -/
  mitLadung : Wertung
  deriving DecidableEq, Repr

/-- § 77 Abs 3: Wie kommt der Bescheid zustande, wenn wegen des Verdachts schon Anzeige an die Staatsanwaltschaft erstattet wurde? Ohne Anzeige sagt dieser Absatz nichts.
    * @key p77/abs3/satz1
    * @key p77/abs3/satz2 -/
def bescheidweg (anzeigeErstattet : Bool) : Bescheidweg := if anzeigeErstattet then ⟨nein, ja⟩ else ⟨offen, offen⟩

/-- § 77 Abs 4: Darf die Polizei den Betroffenen zur Behandlung vorführen? `pflichtStehtFest`: Der Bescheid gilt oder es ist keiner nötig. Der Absatz erlaubt es bei Angehaltenen; für andere sagt er nichts.
    * @key p77/abs4 -/
def darfVorfuehren (pflichtStehtFest : Wertung) (wo : Aufenthalt) : Wertung := match wo with
  | .angehaltenDeswegen | .angehaltenAndererGrund => pflichtStehtFest
  | .inFreiheit | .zurVernehmungDa => und pflichtStehtFest offen

/-- § 78: Darf die Polizei Zwang anwenden? `pflicht`: Die Mitwirkungspflicht steht fest.
    * @key p78/t1 -/
def zwangErlaubt (pflicht tatsaechlichMoeglich eingriffInKoerper : Wertung) : Wertung := und pflicht (und tatsaechlichMoeglich (nicht eingriffInKoerper))

/-! ## Sätze -/

/-- Ein Foto zur Wiedererkennung ist eine Maßnahme. Eine Behandlung ist es nur, wenn der Betroffene mitwirken muss. -/
theorem spg_ed_begriff :
    Verfahren.foto.massnahme ja = ja ∧ Verfahren.foto.massnahme nein = nein ∧ (Verfahren.anderes nein).massnahme ja = nein ∧ (Verfahren.anderes ja).massnahme ja = ja ∧
    Verfahren.foto.behandlung ja nein = nein ∧ Verfahren.fingerabdruck.behandlung ja ja = ja := by
  decide

/-- Zur Personsfeststellung gehören Name, Geschlecht, Geburtsdatum, Geburtsort und die Namen der Eltern. -/
theorem spg_ed_personsfeststellung :
    (Zuordnung.mk true true true true true ja).personFestgestellt = ja ∧ (Zuordnung.mk true true true true true offen).personFestgestellt = offen ∧
    (Zuordnung.mk false true true true true ja).personFestgestellt = nein ∧ (Zuordnung.mk true false true true true ja).personFestgestellt = nein ∧
    (Zuordnung.mk true true false true true ja).personFestgestellt = nein ∧ (Zuordnung.mk true true true false true ja).personFestgestellt = nein ∧
    (Zuordnung.mk true true true true false ja).personFestgestellt = nein := by
  decide

/-- Befund: Nach einer Verurteilung wegen der Tat gilt der Verdacht als fortbestehend. -/
theorem spg_ed_verurteilt :
    (Verdachtslage.mk nein true ja).besteht = ja ∧ (Verdachtslage.mk nein false ja).besteht = nein ∧ (Verdachtslage.mk ja true nein).besteht = nein := by
  decide

/-- Verdacht einer gerichtlich strafbaren Vorsatztat, keine Verurteilung. -/
def beispielVerdacht : Verdachtslage := ⟨ja, false, ja⟩

/-- Befund: Der Verdacht allein genügt nicht. Es braucht die kriminelle Verbindung oder die Prognose. Drei Mitglieder machen eine Verbindung, zwei nicht. Fahrlässigkeit reicht nie. -/
theorem spg_ed_verdacht :
    darfBehandeln (.verdacht beispielVerdacht nein nein nein) ja = nein ∧ darfBehandeln (.verdacht beispielVerdacht nein ja nein) ja = ja ∧ darfBehandeln (.verdacht beispielVerdacht nein nein ja) ja = ja ∧
    darfBehandeln (.verdacht beispielVerdacht (GefaehrlicherAngriff.kriminelleVerbindung 3 ja) nein nein) ja = ja ∧
    darfBehandeln (.verdacht beispielVerdacht (GefaehrlicherAngriff.kriminelleVerbindung 2 ja) nein nein) ja = nein ∧
    darfBehandeln (.verdacht { beispielVerdacht with gerichtlichVorsaetzlich := nein } ja ja ja) ja = nein ∧ darfBehandeln (.verdacht { beispielVerdacht with verdacht := nein } ja ja ja) ja = nein ∧
    darfBehandeln (.verdacht beispielVerdacht nein ja nein) nein = nein ∧ darfBehandeln (.verdacht beispielVerdacht nein offen nein) ja = offen := by
  decide

/-- Befund: Auch bei einer kriminellen Verbindung und auch bei Unverdächtigen muss die Abnahme im Einzelfall unbedingt erforderlich sein. Ist das nicht geprüft, bleibt das Ergebnis offen. -/
theorem spg_ed_unbedingt_erforderlich :
    darfBehandeln (.verdacht beispielVerdacht ja nein nein) nein = nein ∧ darfBehandeln (.verdacht beispielVerdacht ja nein nein) offen = offen ∧ darfBehandeln (.spurenAussortieren ja ja ja) nein = nein ∧ darfBehandeln (.spurenAussortieren ja ja ja) offen = offen := by
  decide

/-- Befund: Auch Unverdächtige kann es treffen, wenn man Spuren aussortieren muss oder die Identität anders nicht klären kann. -/
theorem spg_ed_unverdaechtig :
    darfBehandeln (.spurenAussortieren ja ja ja) ja = ja ∧ darfBehandeln (.spurenAussortieren nein ja ja) ja = nein ∧ darfBehandeln (.spurenAussortieren ja nein ja) ja = nein ∧ darfBehandeln (.spurenAussortieren ja ja nein) ja = nein ∧
    darfBehandeln (.identitaet (.hilflosigkeit ja ja) nein) ja = ja ∧ darfBehandeln (.identitaet (.hilflosigkeit ja ja) ja) ja = nein ∧ darfBehandeln (.identitaet .keiner nein) ja = nein := by
  decide

/-- Gesundheitsdaten nur für lebenswichtige Interessen; andere Gefahrenhinweise immer. -/
theorem spg_ed_mitspeichern :
    Angabe.identitaet.erlaubt = ja ∧ Angabe.grund.erlaubt = ja ∧ (Angabe.gefaehrlichkeit false nein).erlaubt = ja ∧ (Angabe.gefaehrlichkeit true ja).erlaubt = ja ∧ (Angabe.gefaehrlichkeit true nein).erlaubt = nein ∧
    (Anlass.verdacht beispielVerdacht ja nein nein).personsfeststellung = ja ∧ (Anlass.verdacht beispielVerdacht nein nein nein).personsfeststellung = nein ∧ (Anlass.spurenAussortieren ja ja ja).personsfeststellung = offen := by
  decide

/-- Bei Vermissten nur, wenn Suizid, Gewalttat oder Unfall zu befürchten ist. Angehörige helfen freiwillig und müssen das erfahren. -/
theorem spg_ed_vermisst :
    Befuerchtung.suizid.vermisstenspuren ja = ja ∧ Befuerchtung.gewalttat.vermisstenspuren ja = ja ∧ Befuerchtung.unfall.vermisstenspuren nein = nein ∧ Befuerchtung.anderes.vermisstenspuren ja = nein ∧
    hinweise true = [.amtlich, .freiwillig] ∧ hinweise false = [] := by
  decide

/-- An Leichen, wenn die Identität unklar ist oder Spuren eines Angriffs vermutlich von dem Toten stammen. -/
theorem spg_ed_leiche : anLeiche nein nein nein = ja ∧ anLeiche ja nein ja = nein ∧ anLeiche ja ja nein = nein ∧ anLeiche ja ja ja = ja := by
  decide

/-- Befund: Zuerst die Aufforderung mit Grund. Wer nicht mitmacht, bekommt einen Bescheid, außer er ist aus demselben Grund angehalten oder zur Vernehmung da. -/
theorem spg_ed_ablauf :
    naechsterSchritt ja false false .inFreiheit = .auffordern ∧ naechsterSchritt ja false false .angehaltenDeswegen = .auffordern ∧ naechsterSchritt ja true true .inFreiheit = .durchfuehren ∧
    naechsterSchritt ja true false .inFreiheit = .bescheid ∧ naechsterSchritt ja true false .angehaltenAndererGrund = .bescheid ∧
    naechsterSchritt ja true false .angehaltenDeswegen = .pflichtOhneBescheid ∧ naechsterSchritt ja true false .zurVernehmungDa = .pflichtOhneBescheid ∧
    naechsterSchritt nein true false .angehaltenDeswegen = .nichtErlaubt ∧ naechsterSchritt offen true false .inFreiheit = .offen ∧ bescheidweg true = ⟨nein, ja⟩ ∧ bescheidweg false = ⟨offen, offen⟩ := by
  decide

/-- Vorführen darf die Polizei Angehaltene, deren Pflicht feststeht. Zwang endet an der körperlichen Integrität. -/
theorem spg_ed_vorfuehrung_zwang :
    darfVorfuehren ja .angehaltenDeswegen = ja ∧ darfVorfuehren ja .angehaltenAndererGrund = ja ∧ darfVorfuehren nein .angehaltenAndererGrund = nein ∧ darfVorfuehren ja .inFreiheit = offen ∧ darfVorfuehren nein .zurVernehmungDa = nein ∧
    zwangErlaubt ja ja nein = ja ∧ zwangErlaubt ja ja ja = nein ∧ zwangErlaubt ja nein nein = nein ∧ zwangErlaubt nein ja nein = nein ∧ zwangErlaubt ja ja offen = offen := by
  decide

/-- Gegen den Bescheid gibt es vier Wochen Zeit für eine Beschwerde. -/
theorem spg_ed_beschwerde : VwGVG.Beschwerde.beschwerdefristWochen .bescheid = 4 := by
  decide

end AustrianLawLean.SPG.Erkennungsdienst
