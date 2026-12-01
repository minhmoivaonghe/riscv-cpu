lỗi trong quá trình thiết kế kiểm thử :
1 : sử dụng ban đầu sử dụng alu_result nối từ module design đến test bench để kiểm tra đáp án nhưng nhận thấy khi thiết kế thêm các lệnh nhảy b type, j type, load thì khi so sánh như thế sảy ra các trường hợp khi chạy bằng simulation sai tôi phân tích và sau đó đã tìm được lỗi nằm ở test bench vì alu_result chỉ nhận dữ liệu từ ALU nên phải tìm phương pháp thay thế nhưng vẫn đảm bảo alu chạy đúng sử dụng wb_data;
    wire [31:0] wb_data = (is_jal || is_jalr) ? (pc + 4) :
                          (is_load)           ? load_out :
                                                alu_result;
khi thiết kể được cổng này thì chỉ cần lấy trực tiếp giá trị này để so sánh với mô tả đáp án đã được sinh mới model;

2 : ban đầu tôi để cổng we là wire và cho bằng tổ hợp we = (state === excute) tức là bật we khi state đến excute là bắt đầu ghi vào ram nhưng khi đó tôi thiết kế toàn bộ bộ lọc alu_op bằng funct3 & funct7 ở trong state excute và tôi sử dụng non-blocking cho toàn bộ alu_op khi chạy simulation tôi phát hiện sai các trường hợp của s type khi coi wave form và xem cẩn thận các giá trị ảnh hưởng thì nhận ra rằng ram đang ghi sai địa chỉ vì trước cả cạnh lên của clock tại state excute (state đã được cập nhật bằng non-bloking ở state decode) thì ở cuối clock lên tại state decode state đã được cập nhật giá trị mới là excute nên ngay tại cuối state đó thì we đã được bật lên 1 nên alu sẽ bắt đầu tính toán với alu op cũ nên đương nhiên nếu alu op trước lệnh s type không phải là phép + thì sẽ bị sai lệch kết quả phát hiện được lỗi cũng như quy trình phát sinh lỗi thì tôi fix bằng cách chuyển we thành non-blocking và chuyển toàn bộ bộ lọc alu_op thành blocking để tính toán ngay khi có giá trị đầu vào và sau đó chỉ cần đặt non blocking we nằm trong state smem khi là lệnh stpye còn các lệnh bình thường thì excute (thiết kế như vậy để có thể tường minh khi debug dễ hơn với các lỗi sau) 
                smem: begin
                    mem_we <= 1;
                    state  <= write;
                end
                write: begin
                    mem_we <= 0;
                end

3 : 