# Nacharbeit Thema H, Teil 1: Trennung und Obsorge (30. 12. 2026)

Branch `baum-h`. Grundlage: `reviews/2026-12-30-baum-h1-review.md` und die Vorgaben des Koordinators. Jetzt 10 Bilder Trennung und 5 Bilder Obsorge (vorher 7 und 4). Kein Push, kein PR, kein Gate, kein Vollbau, kein npm-Bau.

## K1

- **K1-1** behoben: Frage „innerhalb dieses Jahres“, mit „unklar“ zu „sofort beraten“; „nein“ behält die Hemmung. `trennung_frist_wie_modell` wertet das Bild aus.
- **K1-2** behoben (mit K2-12): zuerst „Wer hat die Obsorge?“, dann „vereinbart oder bestimmt, dass es so ist genügt nicht“; „weiß nicht“ führt zu „nicht umziehen“. Neu `verlegungNachObsorge` (`ABGB/ObsorgeInhalt.lean`), weil `wohnortInsAusland` die Obsorge nicht liest.
- **K1-3** behoben: „der, dem sie nicht gehört“; eigene Frage für den guten Grund des Kindes; beim Hausrat zählen Kind und Vereinbarung nicht.
- **K1-4** behoben: getrennte Kästen für persönlich/Beruf, Unternehmen (mit Bestandsschutz) und Eingebrachtes; bloße Geldanlage fällt nicht unter „Unternehmen“; „Umbau“ durch 1 Ob 262/15h (Volltext) gedeckt.
- **K1-5** behoben: neue Frage „Hat der andere schon geklagt?“ und Bild 10 „Sie sind geklagt“; § 69 Abs 2 nur für die geklagte Person (Bild 7). Keine Frist genannt, weil § 61 keine nennt.
- **K1-6** behoben: Bild 7 (wie geschieden) und Bild 8 (Schuld) vor Bild 9 (§ 68a); alle Kästen ohne vollen Anspruch verweisen auf Bild 9; § 68a Abs 3 in beiden Kästen.
- **K1-7** behoben: eigene Frage zur Aufforderung, auch der Kasten sagt es.
- **K1-8** behoben: „große Zahlungen für Haus oder Wohnung kann man manchmal zurückverlangen: bald beraten“; „Arbeit“ nicht genannt (6 Ob 89/24t im Volltext gelesen, keine Verjährungsfrist genannt).

## K2

- **K2-1** behoben: Frage „bedroht, verletzt, verfolgt oder seelisch gequält“; „unklar“ führt zum Schutz; Kasten: Fristen laufen, dann ab Frage 2.
- **K2-2** behoben: „Schon rechtskräftig?“; „nein“ und „unklar“ zu „Frist kann laufen“; „ja“ zu den Bildern 5 und 7.
- **K2-3** behoben: Frage „Streit nur um die Schuld zählt nicht“, dazu ein Satz auf der Seite.
- **K2-4** behoben: „unklar“ gezeichnet bei `gew`, `rks`, `rk`, `jahr`, `gelt`, `fest`, `ich`, `aus` und weiteren; sonst ein Satz am Seitenanfang.
- **K2-5** behoben: Kasten kurz, Unterschiede (§ 15 Abs 3 und 5, § 20 Abs 4 EPG) auf der Seite.
- **K2-6** behoben: sechs Wochen nach § 16 Abs 3 Z 1 ASVG, danach beginnt die Selbstversicherung später.
- **K2-7** behoben: Punkt „Unterhalt sofort verlangen“ (§ 72 EheG, § 94 ABGB, § 382 Z 8 lit a EO); „schriftlich“ nur als Rat.
- **K2-8** behoben: „wirksame“ Vereinbarung; „einvernehmlich“ eigene Frage.
- **K2-9** behoben: Alleinobsorge bei gemeinsamer Obsorge und Antrag ohne Obsorge; maßgebliche Änderung nur „schon endgültig geregelt“.
- **K2-10** behoben: Frage nach bestehendem Beschluss; Gewaltkasten „Polizei, sofort Antrag, auch vorläufig“; Durchsetzbarkeit nach § 110 Abs 1 AußStrG.
- **K2-11** behoben: erste Frage „Ist das Kind weg?“; keine HKÜ-Jahresfrist, weil Art 12 nicht gelesen ist.
- **K2-12** behoben mit K1-2; Alleinobsorge und Ausland bleiben offen.
- **K2-13** behoben: Sätze werten die Bäume mit `auswerten` aus; „Was bewiesen ist“ angepasst.

## K3

- **K3-1** behoben (§ 55 Abs 2).
- **K3-2** behoben: nächster Schritt bei „noch zu früh“, „auch in einer Wohnung“, Vereinbarung auch bei Gericht, Rücknahme bis zur Rechtskraft.
- **K3-3** behoben (mit K1-6).
- **K3-4** behoben: Notariatsakt, eingetragene Partnerschaft, Ausfallsbürge.
- **K3-5** behoben: ab Wirksamkeit, ab Beginn, drei Monate, ab Zustellung, 5 Ob 52/26x Rz 9 (gelesen).
- **K3-6** behoben: „Elternteil oder Kind“, Großeltern mit Antrag, „ab 14“ vor „einig“, § 104 und Besuchsbegleitung auf der Seite.
- **K3-7** behoben: festgestellte Vaterschaft, neue Vereinbarung jederzeit.
- **Fragen und Zweifel** des Reviews: Elternberatung im Modulkopf richtiggestellt; §§ 50 bis 52 und § 59 unter „Nicht im Baum“.

## Anders als vorgeschlagen

- Bild 1 wurde wegen der Breite (950 pt) geteilt, ebenso der Umzug (1171 pt).
- Für die geklagte Person ein eigenes Bild statt eines Kastens.
- „Ist das Kind weg?“ als eigene erste Frage statt im Gefahr-Kasten.

## Gemeinsame Dateien

`tools/DotExport.lean` (vier neue Zeilen: `trennung-stand`, `-kind`, `-beklagt`, `obsorge-umzug-beide`) und `site/module.md` (Zeile `EheG/DiagrammTrennung`) gehören zu H1.

## Prüfungen

- Die drei Module bauen; `dot_export.sh` neu, alle 15 Bilder unter 800 pt; fremde SVG-Änderungen zurückgesetzt.
- Mutation `verlegungNachObsorge`: 6 gültig, 6 getötet, 0 überlebt.
- `alle.sh`: 69 Prüfungen, rot waren `modul`, `quellen` (beide `site/module.md`) und `zitate` (zwei Kommentare). Alle behoben; `module_erzeugen.py --pruefen` und `zitate_gate.py` danach ohne unsere Dateien. `alle.sh` nicht vollständig wiederholt.
- `vorpruefung.py`: ein Hinweis, `fristBaum` steht auf keiner Übersichtsseite. Die Frist steht schon in `site/fristen.md` (§ 95 EheG, mit Verweis auf `EheG/Aufteilung.lean`); der Baum rechnet nichts Eigenes.

## Ungeprüft und Zweifel

- Nicht gelesen: Art 12 HKÜ, Übergangsrecht für Kinder vor dem 1. 2. 2013, Verjährung in der Lebensgemeinschaft. RS0118836 nur laut Review.
- Kein unabhängiges Review dieser Fassung; die Seiten nicht im Browser angesehen. Alle 15 Bilder als PNG angesehen.
- Bild 10 rät „sofort beraten“ ohne Frist.

## Nachkontrolle durch den Koordinator

- Bild 5: Die Frage „Wurde er innerhalb dieses Jahres …“ nannte nicht, worum es geht; jetzt „Wurde der Anspruch auf Aufteilung …“.
- Bild 10: „den starken Unterhalt“ heißt jetzt „den Unterhalt wie in der Ehe“, wie in Bild 7.
