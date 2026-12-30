---
titel: Bgld. HKG § 28 Abs 1: Das Zeitfenster der umfassenden Überprüfung ergibt keinen klaren Sinn
bestimmung: § 28 Abs 1 Schlussteil Burgenländisches Heizungs- und Klimaanlagengesetz (Bgld. HKG), Zeitraum für die umfassende Überprüfung
art: verstümmelter Satz (Fehler im Landesgesetzblatt)
issue: 1573
modul: AustrianLawLean/BgldHKG/Ueberpruefung.lean
kurz: Die umfassende Überprüfung darf „von drei Monaten vor oder einem Monat innerhalb von drei Monaten nach“ dem Termin erfolgen. Der Satz nennt zwei Zeiträume ineinander. So steht er schon im Landesgesetzblatt.
---

## Wortlaut

Geltende Fassung (`LBG40023954`):

> „Die umfassende Überprüfung kann auch jeweils von drei Monaten vor oder einem Monat innerhalb von drei Monaten nach dem sich aus diesem Absatz ergebenden Zeitpunkt erfolgen, …“

Der Parallelsatz für die einfache Überprüfung (§ 27 Abs 1) lautet dagegen: „innerhalb von drei Monaten vor oder innerhalb von einem Monat nach“.

## Fassungsgeschichte

* **LGBl. Burgenland Nr. 70/2021, Z 72** ([authentisch](https://www.ris.bka.gv.at/Dokumente/LgblAuth/LGBLA_BU_20210928_70/LGBLA_BU_20210928_70.pdf)): In § 28 Abs 1 letzter Satz wird nur „eines Monats vor oder“ durch „von drei Monaten vor oder einem Monat“ ersetzt. Der folgende Teil „innerhalb von drei Monaten nach“ bleibt stehen.

## Was ungereimt ist

Nach der Novelle stehen „drei Monaten vor“, „einem Monat“ und „innerhalb von drei Monaten nach“ hintereinander. Ob nach dem Termin ein Monat oder drei Monate Zeit sind, lässt sich dem Satz nicht entnehmen. Wahrscheinlich sollte er wie § 27 Abs 1 lauten: drei Monate davor, ein Monat danach.

## Aussage der Materialien

Nicht durchgesehen.

## Was das Modell tut

`BgldHKG.Ueberpruefung.umfassendImFenster` antwortet `ja` von einem Monat vor bis einem Monat nach dem Termin, `nein` mehr als drei Monate davor oder danach und dazwischen `offen`. Issue #1573.
