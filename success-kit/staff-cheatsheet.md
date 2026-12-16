# Staff Cheatsheet

Thanks for contacting Infortrend technical support! We have received your email and will share our analysis once we review the details. Please follow the instructions below and provide the requested information.

## Quick Navigation

* **All product lines:** Refer to **A. Prerequisites**
* **Controller failed issue:** Refer to **B. Controller issue**
* **Management page can't access issue:** Refer to **C. Management page issue**
* **Function related issue:** Refer to **D. Function related issues**
* **Performance related issue:** Refer to **E. Performance related issue**
* **Product usage inquiry:** Refer to the official user manual — [EonStor GS User Manual](https://www.infortrend.com/us/products/service-download/user-manual/EonStor%20GS?s=GS%204000U&m=GS%204024U)
* **Urgent support:** If the system cannot be recovered after troubleshooting, call the **Premium Service Hot Lines**.

---

## A. Prerequisites

Export logs and coredump:

### (DS)
1. Run **SANwatch**.
2. Go to **System > Export System Information > With coredump**.

### (GS)
1. Access the **GS management page**.
2. Go to **Settings > System > Maintenance > Diagnostic information > Diagnostic log > Export > System coredump > Export**.

### (KS)
* **A. Access KS management page:** Go to **EonOne > Dashboard > Events > Export**.
* **B. Access KS platform management portal:** Go to **EonKube > Admin > Dashboard**.

---

## B. Controller Issue

* **(DS):** Re-insert the failed controller first. After the failed controller comes back online, export the log and coredump and send them to Infortrend.
* **(GS):** Re-insert the failed controller first. After the failed controller comes back online, export the log and coredump and send them to Infortrend.
* **(KS):** N/A

---

## C. Management Page Issue

### (DS)
1. Press the **service button** on the front panel of the chassis.
   * For the exact location of the service button, refer to the [EonStor DS Hardware Manual](https://www.infortrend.com/us/products/service-download/user-manual/EonStor%20DS?s=DS%204000U&m=DS%204024U).
2. Hold the service button until the front panel **white LED** turns on.
3. Hard-reset the **DS** unit.
4. Export the log and coredump and send them to Infortrend.

### (GS)
1. Restart the UI service via SSH following the note below:
   * [SSH UI Restart Note](https://www.evernote.com/shard/s391/sh/809066fc-b9ed-41d8-b310-f1a461eb4d34/8c19d053043aa5e5e6fe34219671ea69)
2. If the management page is still inaccessible after restarting the UI service, hard-reset the **GS** unit.
3. Export the log and send it to Infortrend.

---

## D. Function Related Issues

### (DS / GS / KS)
* Export the diagnostic log and send it to Infortrend.

---

## E. Performance Related Issue

### (DS)
Capture **dhio** (drive side status) on DS:
1. Open the command line.
2. Type `ftp [GS management IP]`.
3. Enter `dumpdata` as the login user, and press **Enter** for the password.
4. When the slow symptom occurs, type `get dumpdata.GetCacheDetail.a.3`.
5. Locate the `dhio` file in the current command line directory (for example, `C:\Users\xxxxx`).
6. Export the log.

### (GS Block)
* Follow the same steps as **(DS)**.

### (GS File)

#### 1. Get `iostat` on NAS backend via PuTTY
1. Open **PuTTY**.
2. Go to **Session > Logging**, select **All session output**, and assign a **Log file name**.
3. Log in to the **GS NAS backend** using the note below:
   * [GS NAS Backend Login Note](https://www.evernote.com/shard/s391/sh/809066fc-b9ed-41d8-b310-f1a461eb4d34/8c19d053043aa5e5e6fe34219671ea69)
4. Run `iostat map` to list all data volumes.
5. Run `iostat` to capture each data volume **when the performance issue occurs** for a few seconds.

#### 2. Capture Wireshark network packets on a client PC
1. Open **Wireshark** on one client PC and prepare to capture network packets.
2. Start capturing packets **when the performance issue occurs**.
3. Capture for **2 minutes**.
4. Stop capturing.

#### 3. Check CPU / memory usage in EonOne
1. Switch to the **NAS** section in **EonOne**.
2. Take a screenshot of the **NAS CPU / memory usage**.

#### 4. Capture `dhio` (drive side status) on GS
1. Open the command line.
2. Type `ftp [GS management IP]`.
3. Enter `dumpdata` as the login user, and press **Enter** for the password.
4. When the slow symptom occurs, type `get dumpdata.GetCacheDetail.a.3`.
5. Locate the `dhio` file in the current command line directory (for example, `C:\Users\xxxxx`).
6. Export the log **when the performance issue occurs**.

### (KS Server)
* N/A

