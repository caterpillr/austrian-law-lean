import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Teilzeitnutzungsgesetz 2011: Anwendungsbereich, Vertragsarten und Rechtsprechung zum Time-Sharing

Quelle: RIS, Teilzeitnutzungsgesetz 2011 (TNG 2011), BGBl. I Nr. 8/2011, Gesetzesnummer 20007145, Fassung vom
11. Dezember 2026, CC BY 4.0. Die zitierten Bestimmungen gelten unverändert seit 23. Februar 2011 (§ 19 in der Fassung
BGBl. I Nr. 50/2016 seit 9. Juli 2016, nach dem Kopf des RIS-Dokuments).

**§ 1 TNG 2011** (NOR40126614): Abs 1: „Dieses Bundesgesetz regelt bestimmte Aspekte von Teilzeitnutzungs-,
Nutzungsvergünstigungs-, Tauschsystem- und Vermittlungsverträgen, die zwischen einem Unternehmer und einem Verbraucher
(§ 1 KSchG) angebahnt oder abgeschlossen werden.“ Abs 2: „Soweit Vereinbarungen zum Nachteil des Verbrauchers von den
Bestimmungen dieses Bundesgesetzes abweichen, sind sie unwirksam.“

**§ 2 TNG 2011** (NOR40126615): Abs 1: „In diesem Bundesgesetz bezeichnet der Ausdruck 1. „Teilzeitnutzungsvertrag“
einen Vertrag, mit dem ein Unternehmer einem Verbraucher gegen ein Gesamtentgelt für eine Dauer von mehr als einem Jahr
das dingliche oder obligatorische Recht einräumt, ein oder mehrere Nutzungsobjekte wiederkehrend für jeweils einen
begrenzten Zeitraum zu nutzen, […] 2. „Nutzungsvergünstigungsvertrag“ (in Anhang II: „Vertrag über ein langfristiges
Urlaubsprodukt“) einen Vertrag, mit dem ein Unternehmer einem Verbraucher gegen ein Gesamtentgelt für eine Dauer von
mehr als einem Jahr das Recht einräumt, Preisnachlässe oder sonstige Vergünstigungen in Bezug auf ein oder mehrere
Nutzungsobjekte in Anspruch zu nehmen, […] 3. „Tauschsystemvertrag“ (in Anhang IV: „Tauschvertrag“) einen entgeltlichen
Vertrag über den Beitritt des Verbrauchers zu einem Tauschsystem, […] 4. „Vermittlungsvertrag“ (in Anhang III:
„Wiederverkaufsvertrag“) einen entgeltlichen Vertrag über die Unterstützung eines Verbrauchers bei der Veräußerung oder
dem Erwerb der Rechte, die Gegenstand eines Teilzeitnutzungs- oder Nutzungsvergünstigungsvertrags sind; 5.
„Nutzungsobjekt“ eine zu Wohn- oder Beherbergungszwecken dienende bewegliche oder unbewegliche Sache oder einen Teil
derselben; […]“ Abs 2: „Bei der Berechnung der Dauer im Sinn von Abs. 1 Z 1 und 2 sind allfällige vertraglich
eingeräumte Verlängerungsmöglichkeiten zu berücksichtigen.“

**§ 19 TNG 2011** (NOR40182076): Abs 1: „Dieses Bundesgesetz tritt mit 23. Februar 2011 in Kraft. Es ist auf
Teilzeitnutzungs-, Nutzungsvergünstigungs-, Tauschsystem- und Vermittlungsverträge anzuwenden, die ab diesem Zeitpunkt
geschlossen werden.“ Abs 2: „Das Teilzeitnutzungsgesetz, BGBl. I Nr. 32/1997, tritt mit Ablauf des 22. Februar 2011
außer Kraft. Es ist aber weiterhin auf Teilzeitnutzungsverträge anzuwenden, die vor dem 23. Februar 2011 geschlossen
wurden.“

**§ 21 TNG 2011** (NOR40126634): Das Gesetz setzt die Richtlinie 2008/122/EG um („Mit diesem Bundesgesetz wird die
Richtlinie 2008/122/EG des Europäischen Parlaments und des Rates vom 14. Januar 2009 […] umgesetzt.“).

## Rechtsprechung

Abfragen im RIS am 11. 12. 2026 (`ris.py judikatur`, Justiz): Normen „TNG 2011 §8“, „TNG 2011 §10“, „TNG 2011 §11“,
„TNG §8“, im Review nachgefragt „TNG 2011 §9“ und „TNG 2011 §12“; Suchworte „Teilzeitnutzungsgesetz 2011“, „TNG 2011“, „Nutzungsvergünstigungsvertrag“, „Teilzeitnutzung
Rücktrittsfrist“: **kein Treffer**; beim VwGH Norm „TNG 2011 §18“ und Suchwort „Teilzeitnutzungsvertrag“: kein Treffer.
Auf der Webseite des RIS (Justiz, 11. 12. 2026) kennt das Feld Norm „TNG 2011“ nicht (kein Treffer); die Abfrage mit
Norm „TNG“ (alle Paragraphen beider Gesetze) ergibt zwei Rechtssätze, beide zum TNG 1997: RS0115410 (unten) und
RS0111258 (OGH 8 Ob 286/98m, 26. 11. 1998, SZ 71/202, JJR_19981126_OGH0002_0080OB00286_98M0000_001; Normen § 102 KO,
§ 2 TNG: „Die Leistungen zum Erwerb eines mit der Vereinsmitgliedschaft verbundenen Teilzeitnutzungsrechts […] begründen
im Konkurs des Vereins keine Konkursforderung.“; Insolvenz, nicht modelliert). Zu einem Vertrag nach dem TNG 2011 fand
sich also keine höchstgerichtliche Entscheidung (nicht gefunden). Nebenbei sagt der OGH in 3 Ob 132/15f (siehe unten
und Kopf von `TNG/Zahlung.lean`), das TNG 2011 enthalte wie das TNG 1997 keine Vorschriften über eine höchstzulässige
Bindungsfrist (abgesehen von den Nutzungsvergünstigungsverträgen). Die Suchworte „Time-Sharing“ (19 Treffer),
„Teilzeitnutzungsrecht“ und „Teilzeitnutzungsgesetz“ führen zu Rechtssätzen des OGH zum Time-Sharing aus der Zeit des
Vorgängergesetzes (TNG 1997) und zum allgemeinen Zivilrecht:

* **RS0107389** (OGH 1 Ob 2088/96g und weitere, zuletzt 6 Ob 77/08d; ECLI:AT:OGH0002:1997:RS0107389): „Bei den
  Time-Sharing-Verträgen erwirbt der Kunde regelmäßig gegen ein voraus zu leistendes Entgelt ein - sowohl in dessen
  Gesamtdauer wie auch auf zeitlich bestimmte Nutzungseinheiten je Kalenderjahr - beschränktes Nutzungsrecht an einer
  Ferienimmobilie. Derartige Verträge kommen in den verschiedensten rechtlichen Varianten vor.“ Das deckt, dass § 2
  Abs 1 Z 1 „unabhängig von der für die Rechtseinräumung gewählten Rechtsform“ gilt (Quelle, kein Rechtsprechungssatz).
* **RS0115410** (OGH 6 Ob 104/01i, 6. 6. 2001; ECLI:AT:OGH0002:2001:RS0115410), zum TNG 1997: „Die Richtlinie und das
  TNG enthalten zwingende Bestimmungen über die Informationspflicht des Unternehmers und das Rücktrittsrecht des
  Verbrauchers, nicht aber ein gesetzliches Kündigungsrecht, wie es § 15 KSchG vorsieht.“ Das TNG 2011 hat mit § 16 ein
  Kündigungsrecht eingeführt, aber nur für Nutzungsvergünstigungsverträge (`TNG.Zahlung.kuendigungsrecht_novelle`).
* **RS0110645** (OGH 1 Ob 176/98h und weitere, zuletzt 3 Ob 132/15f; ECLI:AT:OGH0002:1998:RS0110645; Normen ABGB
  § 918, § 1118): „Ein Teilzeitnutzungsverhältnis an einer Immobilie ("Time-Sharing") kann als Dauerschuldverhältnis aus
  wichtigem Grund jederzeit aufgelöst werden. Ist das Teilzeitnutzungsrecht übertragbar, liegt ein wichtiger
  Auflösungsgrund solange nicht vor, als dem Nutzungsberechtigten eine zumutbare Möglichkeit zur Verfügung steht, das
  Teilzeitnutzungsrecht zu marktgerechten Bedingungen zu veräußern.“ Rechtsprechungssatz: `veraeusserbar_kein_wichtiger_grund`.
  Der Volltext der ersten Entscheidung (OGH 1 Ob 176/98h, 25. 8. 1998, SZ 71/141,
  JJT_19980825_OGH0002_0010OB00176_98H0000_000; Vereinsmodell, Grund aus der Sphäre der Nutzungsberechtigten: ein
  Herzinfarkt) sagt, was gilt, wenn der Grund für sich vorläge: „Wären derartige Prämissen einer vorzeitigen Auflösung
  des Dauerschuldverhältnisses verwirklicht, hätten die Kläger - wie bereits erwähnt - aber auch noch darzutun, daß es
  ihnen an einer zumutbaren Möglichkeit fehlte, ihre Teilzeitnutzungsrechte zu derzeit marktgerechten Bedingungen zu
  veräußern.“ Zugleich: „Einer Auflösung aus wichtigem Grund kann im konkreten Fall überdies der Umstand entgegenstehen,
  daß die Teilzeitnutzungsrechte übertragbar sind.“ Für eine Vertragsverletzung des Unternehmers sagt die Entscheidung
  das nicht; der Beisatz T1 (OGH 2 Ob 122/05p, 1. 12. 2005) lautet: „Die vertrags- und statutenwidrigen Löschung des
  Fruchtgenussrechts führt zum Verlust der grundbücherlichen Absicherung der Ferienwohnrechte, was zur Auflösung des
  Vertragsverhältnisses aus wichtigem Grund berechtigt.“ Das Modell beschränkt `Aufloesungslage` daher auf Gründe aus der
  Sphäre des Nutzungsberechtigten. Die Kette des Rechtssatzes endet mit 3 Ob 132/15f (20. 1. 2016); eine spätere
  Entscheidung ist dort nicht verzeichnet (RIS-Webseite, 11. 12. 2026).
* **RS0110644** (OGH 1 Ob 176/98h, 8 Ob 147/08p, 3 Ob 132/15f; ECLI:AT:OGH0002:1998:RS0110644; Normen ABGB § 879, KSchG
  § 6 Abs 1 Z 1): „Wenn ein Teilzeitnutzungsrecht an einer Immobilie ("Time-Sharing") untrennbar an die Mitgliedschaft
  des Nutzungsberechtigten in einem ideellen Verein gebunden ist, ist eine übermäßig lange Bindung an die
  Vereinsmitgliedschaft sittenwidrig und widerspricht im Verhältnis zu Verbrauchern im besonderen § 6 Abs 1 Z 1 KSchG.
  Die zulässige Bindungsfrist wird - je nach den konkreten Bestimmungen des jeweiligen Vertrags - zehn bis fünfzehn
  Jahre betragen.“ Beisatz T1 (OGH 8 Ob 147/08p, 23. 4. 2009, ECLI:AT:OGH0002:2009:0080OB00147.08P.0423.000, ein
  Hotelmodell ohne Verein; ebenso 3 Ob 132/15f): „Nicht die lange Vertragsdauer an sich, sondern die überlange Bindung
  des Verbrauchers an den Vertrag ohne die Möglichkeit, diesen aus anderen als wichtigen Gründen vor Ablauf der
  vereinbarten Vertragszeit auflösen oder die Teilnutzungsrechte effektiv veräußern zu können, ist teilnichtig.“
  OGH 3 Ob 132/15f (20. 1. 2016, ECLI:AT:OGH0002:2016:0030OB00132.15F.0120.000; Urlaubspunkte in Hotels, kein Verein)
  hielt dort „eine Bindungsdauer von 15 Jahren als jedenfalls zulässig“ und ließ offen: „Ob bzw unter welchen Umständen
  (zB im Fall einer - hier nicht geprüften - realistischen Verwertungs-chance) auch eine längere Bindungsdauer als 15
  Jahre zulässig wäre, muss daher nicht geprüft werden.“ Rechtsprechungssatz: `dauer_allein_nie_uebermaessig`;
  Anwendung (Grenzen als Lesart): `bindung_grenzen`.

Die beiden Rechtssätze RS0110645 und RS0110644 stammen aus Entscheidungen zu Verträgen vor 2011 und stützen sich auf
ABGB und KSchG, nicht auf das TNG. Sie auf Verträge nach dem TNG 2011 anzuwenden ist eine **Anwendung** (das allgemeine
Zivilrecht gilt neben dem TNG weiter), keine Aussage des OGH zum TNG 2011.

## Befunde

* **Zwei Gesetze nach dem Abschlusstag (`fassung_grenze`):** Ein Teilzeitnutzungsvertrag vom 22. Februar 2011 fällt unter
  das TNG 1997, einer vom 23. Februar 2011 unter das TNG 2011; maßgeblich ist der Abschluss, nicht die Nutzung (§ 19 Abs 1
  und 2). Für die anderen drei Vertragsarten vor dem 23. Februar 2011 ordnet § 19 keines der beiden Gesetze an (`none`);
  ob das TNG 1997 selbst sie erfasste, ist nicht geprüft (sein Wortlaut ist nicht modelliert).
* **„Mehr als ein Jahr“ zählt die Verlängerung mit (`dauer_grenze`, `spaeteres_ende_bleibt_erfasst`):** Ein Vertrag über
  genau ein Jahr ist kein Teilzeitnutzungsvertrag, einer über ein Jahr und einen Tag schon. Die Verlängerungsmöglichkeit
  (§ 2 Abs 2) geht im Modell als späterer letzter Tag ein (Eingabe, siehe Feld `letzterTag`); für jeden Vertrag im
  Anwendungsbereich gilt: Ein späterer letzter Tag führt nie aus dem Gesetz heraus.
* **Übertragbar und zumutbar verkäuflich: kein wichtiger Grund (`veraeusserbar_kein_wichtiger_grund`):** Nach RS0110645
  gibt es bei einem übertragbaren Recht keinen wichtigen Auflösungsgrund, solange ein zumutbarer Verkauf zu
  marktgerechten Bedingungen möglich ist, und zwar nach 1 Ob 176/98h auch dann, wenn ein Grund aus der Sphäre des
  Nutzungsberechtigten (dort Krankheit) für sich vorläge. Das Modell gilt nur für solche Gründe; für eine
  Vertragsverletzung des Unternehmers sagt die Rechtsprechung das nicht (Beisatz T1, oben). Ist die Verkaufsmöglichkeit
  nicht entschieden, kann das Modell nur „nein“ oder „offen“ sagen, nie „ja“ (`wichtiger_grund_hoechstens_offen`).
* **Lange Bindung: zehn Jahre halten, mehr als fünfzehn ohne Ausstieg nicht (`bindung_grenzen`):** Nach dem Wortlaut
  von RS0110644 liegt die zulässige Bindungsfrist je nach Vertrag zwischen zehn und fünfzehn Jahren. Das Modell liest
  daraus (Anwendung): bis 120 Monate nicht übermäßig, über 180 Monate übermäßig, wenn feststeht, dass der Verbraucher
  weder anders als aus wichtigem Grund auflösen noch effektiv veräußern kann; sonst offen.
* **Die Dauer allein entscheidet nie (`dauer_allein_nie_uebermaessig`):** Nach Beisatz T1 (8 Ob 147/08p) ist nicht die
  lange Dauer an sich teilnichtig, sondern die Bindung ohne Ausstieg. Steht nicht fest, dass der Verbraucher keinen
  Ausstieg hat, ist im Modell keine Dauer übermäßig, auch nicht 30 Jahre.

## Nicht modelliert

* § 2 Abs 1 Z 6 (akzessorische Verträge) nur als Begriff in `TNG/Ruecktritt.lean`; § 3 und § 4 (Werbung,
  Verkaufsveranstaltungen), § 5 (Formblätter nach den Anhängen der Richtlinie), § 6 Abs 1 bis 3 und Abs 6 (Form und
  Inhalt des Vertragsdokuments), § 7 (Vertragssprache) und § 17 (Fälle mit Drittstaatsrecht).
* Die Begriffe „Unternehmer“ und „Verbraucher“ (§ 1 KSchG; siehe `KSchG/Geltungsbereich.lean`), „wiederkehrend“ und
  „begrenzter Zeitraum“: Parameter.
* Das TNG 1997 selbst (nur als Ergebnis von `fassung`).
* Andere Auflösungsgründe als den wichtigen Grund aus der Sphäre des Nutzungsberechtigten nach RS0110645, insbesondere
  die Auflösung wegen einer Vertragsverletzung des Unternehmers (RS0110645 T1), Irrtumsanfechtung (RS0110868), § 15
  KSchG; die Folgen einer zu langen Bindung (Reduktion auf die höchstzulässige Dauer, 3 Ob 132/15f; Fälligkeit des
  Rückforderungsanspruchs erst mit dem Kündigungstermin, 8 Ob 147/08p).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TNG.Begriffe

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Zeitlicher Anwendungsbereich (§ 19) -/

/-- Welches Gesetz für einen Vertrag gilt (§ 19 Abs 1 und 2 TNG 2011). -/
inductive Fassung where
  /-- Teilzeitnutzungsgesetz 2011, BGBl. I Nr. 8/2011: Verträge ab 23. Februar 2011 (§ 19 Abs 1). -/
  | tng2011
  /-- Teilzeitnutzungsgesetz, BGBl. I Nr. 32/1997: Teilzeitnutzungsverträge vor dem 23. Februar 2011 (§ 19 Abs 2). -/
  | tng1997
  deriving DecidableEq, Repr

/-- Der Tag des Inkrafttretens, 23. Februar 2011 (§ 19 Abs 1 Satz 1). -/
def inkrafttreten : Datum := ⟨2011, 2, 23⟩

/-! ## Vertragsarten (§ 1, § 2) -/

/-- Die vier Vertragsarten des § 1 Abs 1, bestimmt in § 2 Abs 1 Z 1 bis 4. -/
inductive Vertragsart where
  /-- § 2 Abs 1 Z 1: Teilzeitnutzungsvertrag. -/
  | teilzeitnutzung
  /-- § 2 Abs 1 Z 2: Nutzungsvergünstigungsvertrag („Vertrag über ein langfristiges Urlaubsprodukt“). -/
  | nutzungsverguenstigung
  /-- § 2 Abs 1 Z 3: Tauschsystemvertrag. -/
  | tauschsystem
  /-- § 2 Abs 1 Z 4: Vermittlungsvertrag („Wiederverkaufsvertrag“). -/
  | vermittlung
  deriving DecidableEq, Repr

/-- § 19 Abs 1 Satz 2 und Abs 2 Satz 2: maßgeblich ist der Tag des Vertragsabschlusses. Ab 23. Februar 2011 gilt das
    TNG 2011 für alle vier Vertragsarten; davor ordnet § 19 Abs 2 das TNG 1997 nur für Teilzeitnutzungsverträge an.
    `none`: § 19 ordnet für diesen Vertrag keines der beiden Gesetze an; ob das TNG 1997 ihn nach seinem eigenen
    Anwendungsbereich erfasste, ist nicht geprüft (das TNG 1997 ist nicht modelliert). -/
def fassung (art : Vertragsart) (abschluss : Datum) : Option Fassung :=
  if inkrafttreten.toTag ≤ abschluss.toTag then some .tng2011
  else if art = .teilzeitnutzung then some .tng1997
  else none

/-- **Grenze beidseitig (§ 19):** Teilzeitnutzungsvertrag am 22. Februar 2011: TNG 1997; am 23. Februar 2011: TNG 2011.
    Nutzungsvergünstigungs-, Tauschsystem- und Vermittlungsvertrag vom 22. Februar 2011: § 19 ordnet keines der beiden
    an (§ 19 Abs 2 nennt nur Teilzeitnutzungsverträge). -/
theorem fassung_grenze :
    fassung .teilzeitnutzung ⟨2011, 2, 22⟩ = some .tng1997 ∧
    fassung .teilzeitnutzung ⟨2011, 2, 23⟩ = some .tng2011 ∧
    fassung .nutzungsverguenstigung ⟨2011, 2, 22⟩ = none ∧
    fassung .tauschsystem ⟨2011, 2, 22⟩ = none ∧
    fassung .vermittlung ⟨2011, 2, 22⟩ = none ∧
    fassung .nutzungsverguenstigung ⟨2011, 2, 23⟩ = some .tng2011 := by decide

/-- Ein Vertrag, wie ihn § 1 und § 2 Abs 1 beschreiben. Die Begriffe des KSchG und die Vertragsinhalte „wiederkehrend“
    und „begrenzter Zeitraum“ gehen als Feststellungen (Tatsachen aus dem Vertrag) ein; wer sie für zweifelhaft hält,
    muss sie vorher entscheiden, das Modell hat dafür keinen Offen-Ausgang. -/
structure Vertrag where
  /-- Art des Vertrags (§ 2 Abs 1 Z 1 bis 4). -/
  art : Vertragsart
  /-- § 1 Abs 1: zwischen einem Unternehmer und einem Verbraucher (§ 1 KSchG) angebahnt oder abgeschlossen. -/
  unternehmerUndVerbraucher : Bool
  /-- § 2 Abs 1 Z 1 und 2: „gegen ein Gesamtentgelt“; Z 3 und 4: „entgeltlichen Vertrag“. -/
  entgeltlich : Bool
  /-- § 2 Abs 1 Z 1 und 5: Das Nutzungsobjekt dient Wohn- oder Beherbergungszwecken und wird wiederkehrend für jeweils
      einen begrenzten Zeitraum genutzt (bei Z 2: Vergünstigungen in Bezug auf solche Objekte). Für Z 3 und 4 ohne
      Bedeutung. -/
  nutzungsobjektPasst : Bool
  /-- Erster Tag der Vertragsdauer. -/
  beginn : Datum
  /-- Letzter Tag der Vertragsdauer einschließlich aller vertraglich eingeräumten Verlängerungsmöglichkeiten
      (§ 2 Abs 2). -/
  letzterTag : Datum
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 1 und 2 mit Abs 2: „für eine Dauer von mehr als einem Jahr“. *Lesart:* Der letzte Tag zählt mit; die
    Dauer übersteigt ein Jahr, wenn der letzte Tag nicht vor dem Jahrestag des Beginns liegt (Beginn 1. Jänner 2027:
    letzter Tag 31. Dezember 2027 ist genau ein Jahr, letzter Tag 1. Jänner 2028 ein Jahr und ein Tag). Jahre nach
    `Grundlagen.Datum.plusJahre`, der den 29. Februar im Folgejahr auf den 28. Februar setzt: Bei Beginn am 29. Februar
    2028 ist der Jahrestag der 28. Februar 2029, ein letzter Tag 28. Februar 2029 ergibt also schon „mehr als ein Jahr“,
    27. Februar 2029 nicht (*Lesart*, `schaltjahr_beginn`). -/
def dauerUeberEinJahr (beginn letzterTag : Datum) : Bool :=
  decide ((Datum.plusJahre beginn 1).toTag ≤ letzterTag.toTag)

/-- § 1 Abs 1 mit § 2 Abs 1: Fällt der Vertrag unter das TNG 2011 (sachlich; zeitlich siehe `fassung`)? `false` heißt
    nur: nicht im Anwendungsbereich dieses Gesetzes; andere Gesetze (KSchG, FAGG, ABGB) sind nicht modelliert. -/
def imAnwendungsbereich (v : Vertrag) : Bool :=
  v.unternehmerUndVerbraucher && v.entgeltlich &&
  match v.art with
  | .teilzeitnutzung | .nutzungsverguenstigung => v.nutzungsobjektPasst && dauerUeberEinJahr v.beginn v.letzterTag
  | .tauschsystem | .vermittlung => true

/-- Beispiel: Ferienwohnung jedes Jahr in der ersten Augustwoche, Beginn 1. Jänner 2027, Laufzeit genau ein Jahr. -/
def jahresvertrag : Vertrag :=
  { art := .teilzeitnutzung, unternehmerUndVerbraucher := true, entgeltlich := true, nutzungsobjektPasst := true,
    beginn := ⟨2027, 1, 1⟩, letzterTag := ⟨2027, 12, 31⟩ }

/-- **Grenze beidseitig (§ 2 Abs 1 Z 1):** Genau ein Jahr ist nicht „mehr als ein Jahr“, ein Jahr und ein Tag schon. -/
theorem dauer_grenze :
    imAnwendungsbereich jahresvertrag = false ∧
    imAnwendungsbereich { jahresvertrag with letzterTag := ⟨2028, 1, 1⟩ } = true := by decide

/-- Beispiel zur Lesart am 29. Februar: Beginn 29. Februar 2028, letzter Tag 27. Februar 2029: nicht mehr als ein Jahr;
    letzter Tag 28. Februar 2029: mehr als ein Jahr. -/
theorem schaltjahr_beginn :
    dauerUeberEinJahr ⟨2028, 2, 29⟩ ⟨2029, 2, 27⟩ = false ∧ dauerUeberEinJahr ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = true := by
  decide

/-- *Ausgewiesen* (Beispiel zur Eingabe nach § 2 Abs 2): Derselbe Jahresvertrag mit einer vertraglichen
    Verlängerungsmöglichkeit um ein Jahr wird mit dem letzten möglichen Tag 31. Dezember 2028 eingegeben und ist dann ein
    Teilzeitnutzungsvertrag; der Satz rechnet nur `dauerUeberEinJahr` mit diesem Datum aus. -/
theorem verlaengerung_zaehlt :
    imAnwendungsbereich jahresvertrag = false ∧
    imAnwendungsbereich { jahresvertrag with letzterTag := ⟨2028, 12, 31⟩ } = true := by decide

/-- **Satz (§ 2 Abs 2, Monotonie):** Rechnet man zu einem Vertrag, der unter das Gesetz fällt, eine Verlängerung hinzu
    (späterer letzter Tag), bleibt er im Anwendungsbereich. Für alle Verträge und alle späteren Tage. -/
theorem spaeteres_ende_bleibt_erfasst (v : Vertrag) (spaeter : Datum)
    (h : v.letzterTag.toTag ≤ spaeter.toTag) (hv : imAnwendungsbereich v = true) :
    imAnwendungsbereich { v with letzterTag := spaeter } = true := by
  cases hart : v.art <;>
    simp_all [imAnwendungsbereich, dauerUeberEinJahr] <;> omega

/-- **Satz (§ 2 Abs 1 Z 3 und 4):** Tauschsystem- und Vermittlungsverträge brauchen keine Mindestdauer: Für jeden
    solchen Vertrag hängt der Anwendungsbereich nur an Unternehmer und Verbraucher und an der Entgeltlichkeit, nicht an
    Beginn, Ende oder Nutzungsobjekt. -/
theorem tausch_vermittlung_ohne_dauer (v : Vertrag) (h : v.art = .tauschsystem ∨ v.art = .vermittlung) :
    imAnwendungsbereich v = (v.unternehmerUndVerbraucher && v.entgeltlich) := by
  rcases h with h | h <;> simp [imAnwendungsbereich, h]

/-- Beispiel: ein entgeltlicher Vermittlungsvertrag über drei Monate fällt unter das Gesetz (§ 2 Abs 1 Z 4 nennt keine
    Dauer). -/
theorem vermittlung_ohne_mindestdauer :
    imAnwendungsbereich { jahresvertrag with art := .vermittlung, letzterTag := ⟨2027, 3, 31⟩ } = true := by decide

/-- Ohne Verbraucher kein Vertrag nach § 1 Abs 1 (etwa zwischen zwei Unternehmern). -/
theorem ohne_verbraucher_nicht_erfasst :
    imAnwendungsbereich { jahresvertrag with unternehmerUndVerbraucher := false, letzterTag := ⟨2037, 12, 31⟩ } = false := by
  decide

/-! ## Rechtsprechung: Auflösung aus wichtigem Grund (RS0110645) -/

/-- Lage für die Auflösung eines Teilzeitnutzungsverhältnisses an einer Immobilie aus wichtigem Grund (RS0110645), für
    einen Grund aus der Sphäre des Nutzungsberechtigten (wie in 1 Ob 176/98h: Krankheit). Die Auflösung wegen einer
    Vertragsverletzung des Unternehmers (RS0110645 T1) ist nicht modelliert. -/
structure Aufloesungslage where
  /-- Ist das Teilzeitnutzungsrecht übertragbar (Feststellung aus dem Vertrag)? -/
  uebertragbar : Bool
  /-- Wertung: Steht dem Nutzungsberechtigten eine zumutbare Möglichkeit zur Verfügung, das Recht zu marktgerechten
      Bedingungen zu veräußern? -/
  zumutbareVeraeusserung : Wertung := .offen
  /-- Wertung der übrigen Umstände: Liegt (abgesehen von der Veräußerungsmöglichkeit) ein wichtiger Grund aus der Sphäre
      des Nutzungsberechtigten vor? -/
  wichtigerGrundSonst : Wertung := .offen
  deriving DecidableEq, Repr

/-- RS0110645: Ein wichtiger Auflösungsgrund liegt bei einem übertragbaren Recht nicht vor, solange eine zumutbare
    Veräußerung zu marktgerechten Bedingungen möglich ist. Sonst entscheidet die Wertung der übrigen Umstände. Als
    Verknüpfung: übertragbar → `und wichtigerGrundSonst (nicht zumutbareVeraeusserung)`. -/
def wichtigerGrund (a : Aufloesungslage) : Wertung :=
  if a.uebertragbar then Wertung.und a.wichtigerGrundSonst (Wertung.nicht a.zumutbareVeraeusserung)
  else a.wichtigerGrundSonst

/-- **Rechtsprechungssatz (RS0110645, 1 Ob 176/98h):** Ist das Recht übertragbar und ein zumutbarer Verkauf zu
    marktgerechten Bedingungen möglich, gibt es keinen wichtigen Auflösungsgrund, auch wenn die übrigen Umstände aus der
    Sphäre des Nutzungsberechtigten für sich einen ergäben (`sonst = .ja`): Die Nutzungsberechtigten hätten dann „aber
    auch noch darzutun, daß es ihnen an einer zumutbaren Möglichkeit fehlte“, zu veräußern (1 Ob 176/98h, Volltext). Für
    Vertragsverletzungen des Unternehmers gilt das Modell nicht (siehe `Aufloesungslage`). -/
theorem veraeusserbar_kein_wichtiger_grund (sonst : Wertung) :
    wichtigerGrund { uebertragbar := true, zumutbareVeraeusserung := .ja, wichtigerGrundSonst := sonst } = .nein := by
  cases sonst <;> rfl

/-- **Satz:** Ist bei einem übertragbaren Recht die Verkaufsmöglichkeit nicht entschieden, ergibt das Modell nie „ja“. -/
theorem wichtiger_grund_hoechstens_offen (sonst : Wertung) :
    wichtigerGrund { uebertragbar := true, wichtigerGrundSonst := sonst } ≠ .ja := by
  cases sonst <;> decide

/-- Nicht-Leerheit: alle drei Ausgänge. Nicht übertragbar und wichtiger Grund: ja; übertragbar ohne Verkaufsmöglichkeit
    mit wichtigem Grund: ja; übertragbar, Verkaufsmöglichkeit offen, wichtiger Grund bejaht: offen; übertragbar mit
    zumutbarer Verkaufsmöglichkeit: nein. -/
theorem wichtiger_grund_ausgaenge :
    wichtigerGrund { uebertragbar := false, wichtigerGrundSonst := .ja } = .ja ∧
    wichtigerGrund { uebertragbar := true, zumutbareVeraeusserung := .nein, wichtigerGrundSonst := .ja } = .ja ∧
    wichtigerGrund { uebertragbar := true, wichtigerGrundSonst := .ja } = .offen ∧
    wichtigerGrund { uebertragbar := false } = .offen ∧
    wichtigerGrund { uebertragbar := true, zumutbareVeraeusserung := .ja } = .nein := by decide

/-! ## Rechtsprechung: Dauer der Bindung (RS0110644 mit Beisatz T1) -/

/-- RS0110644: Eine übermäßig lange Bindung des Verbrauchers ist sittenwidrig; die zulässige Bindungsfrist beträgt „je
    nach den konkreten Bestimmungen des jeweiligen Vertrags - zehn bis fünfzehn Jahre“. Der Rechtssatz spricht vom
    Vereinsmodell; 8 Ob 147/08p und 3 Ob 132/15f ziehen die Grenze auch bei Hotelmodellen ohne Verein heran. Nach Beisatz T1
    (8 Ob 147/08p) ist „nicht die lange Vertragsdauer an sich“ teilnichtig, sondern die Bindung „ohne die Möglichkeit,
    diesen aus anderen als wichtigen Gründen vor Ablauf der vereinbarten Vertragszeit auflösen oder die
    Teilnutzungsrechte effektiv veräußern zu können“. `ausstieg` ist die Wertung, ob der Verbraucher eine dieser beiden
    Möglichkeiten hat.
    *Anwendung:* bis 120 Monate liegt die Bindung in jedem Fall im Rahmen (`nein`, nicht übermäßig); über 180 Monate ohne
    Ausstieg (`ausstieg = .nein`) in keinem (`ja`); sonst `offen` (zwischen zehn und fünfzehn Jahren hängt es vom Vertrag
    ab; ob über fünfzehn Jahre bei einer realistischen Verwertungschance zulässig sind, ließ 3 Ob 132/15f offen). -/
def bindungUebermaessig (ausstieg : Wertung) (bindungMonate : Nat) : Wertung :=
  if bindungMonate ≤ 120 then .nein
  else if 180 < bindungMonate ∧ ausstieg = .nein then .ja
  else .offen

/-- **Anwendung von RS0110644, Grenzen beidseitig** (die Grenzen bei zehn und fünfzehn Jahren liest das Modell aus dem
    Rahmen „zehn bis fünfzehn Jahre“, *Anwendung*, siehe `bindungUebermaessig`), ohne Ausstieg: 120 Monate: nicht
    übermäßig; 121 Monate: offen; 180 Monate: offen; 181 Monate: übermäßig. Mit festgestelltem Ausstieg bleiben 181
    Monate offen. -/
theorem bindung_grenzen :
    bindungUebermaessig .nein 120 = .nein ∧ bindungUebermaessig .nein 121 = .offen ∧
    bindungUebermaessig .nein 180 = .offen ∧ bindungUebermaessig .nein 181 = .ja ∧
    bindungUebermaessig .ja 181 = .offen ∧ bindungUebermaessig .offen 181 = .offen := by decide

/-- **Rechtsprechungssatz (RS0110644 Beisatz T1, 8 Ob 147/08p):** Nicht die Dauer an sich macht die Bindung
    übermäßig. Für jede Dauer gilt: Steht nicht fest, dass der Verbraucher weder anders als aus wichtigem Grund auflösen
    noch effektiv veräußern kann (`ausstieg ≠ .nein`), ist das Ergebnis nie „übermäßig“. -/
theorem dauer_allein_nie_uebermaessig (ausstieg : Wertung) (m : Nat) (h : ausstieg ≠ .nein) :
    bindungUebermaessig ausstieg m ≠ .ja := by
  unfold bindungUebermaessig
  by_cases h1 : m ≤ 120
  · simp [h1]
  · by_cases h2 : 180 < m ∧ ausstieg = .nein
    · exact absurd h2.2 h
    · simp [h1, h2]

/-- **Satz:** Die Wertung ist in der Bindungsdauer monoton, bei jeder Wertung des Ausstiegs: Ist eine Bindung übermäßig,
    ist es jede längere auch; ist sie nicht übermäßig, ist es jede kürzere auch nicht. -/
theorem bindung_monoton (ausstieg : Wertung) (a b : Nat) (hab : a ≤ b) :
    (bindungUebermaessig ausstieg a = .ja → bindungUebermaessig ausstieg b = .ja) ∧
    (bindungUebermaessig ausstieg b = .nein → bindungUebermaessig ausstieg a = .nein) := by
  unfold bindungUebermaessig
  constructor
  · intro h
    have ha : ¬ a ≤ 120 ∧ 180 < a ∧ ausstieg = .nein := by
      by_cases h1 : a ≤ 120 <;> by_cases h2 : 180 < a ∧ ausstieg = .nein <;> simp_all
    have hb1 : ¬ b ≤ 120 := by omega
    have hb2 : 180 < b ∧ ausstieg = .nein := ⟨by omega, ha.2.2⟩
    simp [hb1, hb2]
  · intro h
    have hb : b ≤ 120 := by
      by_cases h1 : b ≤ 120 <;> by_cases h2 : 180 < b ∧ ausstieg = .nein <;> simp_all
    have ha : a ≤ 120 := by omega
    simp [ha]

/-! ## Die allgemeinen Sätze an Beispielen -/

/-- `spaeteres_ende_bleibt_erfasst` am Vertrag über ein Jahr und einen Tag: auch mit letztem Tag 31. Dezember 2030 im
    Anwendungsbereich. -/
example : imAnwendungsbereich { jahresvertrag with letzterTag := ⟨2030, 12, 31⟩ } = true :=
  spaeteres_ende_bleibt_erfasst { jahresvertrag with letzterTag := ⟨2028, 1, 1⟩ } ⟨2030, 12, 31⟩ (by decide) (by decide)

/-- `tausch_vermittlung_ohne_dauer` an einem Tauschsystemvertrag, der nur einen Tag läuft. -/
example : imAnwendungsbereich { jahresvertrag with art := .tauschsystem, letzterTag := ⟨2027, 1, 1⟩ } = true := by
  rw [tausch_vermittlung_ohne_dauer _ (Or.inl rfl)]; rfl

/-- `veraeusserbar_kein_wichtiger_grund` mit sonst bejahtem wichtigem Grund. -/
example : wichtigerGrund { uebertragbar := true, zumutbareVeraeusserung := .ja, wichtigerGrundSonst := .ja } = .nein :=
  veraeusserbar_kein_wichtiger_grund .ja

/-- `bindung_monoton` an 200 und 240 Monaten ohne Ausstieg: Ist die Bindung über 200 Monate übermäßig, dann auch die
    über 240. -/
example : bindungUebermaessig .nein 240 = .ja := (bindung_monoton .nein 200 240 (by decide)).1 (by decide)

/-- `dauer_allein_nie_uebermaessig` an 30 Jahren (360 Monaten) mit offenem Ausstieg: nicht „übermäßig“. -/
example : bindungUebermaessig .offen 360 ≠ .ja := dauer_allein_nie_uebermaessig .offen 360 (by decide)

/-- `dauer_allein_nie_uebermaessig` an 30 Jahren mit festgestelltem Ausstieg (effektiv veräußerbar): nicht „übermäßig“. -/
example : bindungUebermaessig .ja 360 ≠ .ja := dauer_allein_nie_uebermaessig .ja 360 (by decide)

end AustrianLawLean.TNG.Begriffe
